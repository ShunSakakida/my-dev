## ローカルAPP SYNC


```
# ビルド
GOOS=linux GOARCH=arm64 go build -o bootstrap ./src/golang/appsync_lambda/main.go

# zip化
zip bootstrap.zip bootstrap

# 変数
LAMBDA_FUNK=MyLambdaFunction
APPSYNC_API=MyAppSyncAPI
APPSYNC_DATA_SOURCE=lambda_golang

# ラムダのデプロイ
awslocal lambda create-function \
    --function-name $LAMBDA_FUNK \
    --runtime provided.al2 \
    --handler bootstrap \
    --zip-file fileb://bootstrap.zip \
    --role arn:aws:iam::000000000000:role/lambda-ex \
    --architectures arm64


# appsyncのAPI作成
APPSYNC_API_ID=$(awslocal appsync create-graphql-api \
    --name "$APPSYNC_API" \
    --authentication-type API_KEY | jq -r '.graphqlApi.apiId')


# スキーマ作成・更新
awslocal appsync start-schema-creation \
    --api-id $APPSYNC_API_ID \
    --definition file://src/golang/appsync_lambda/schema.graphql \
    --cli-binary-format raw-in-base64-out


## データソース
awslocal appsync create-data-source \
    --api-id $APPSYNC_API_ID \
    --name $APPSYNC_DATA_SOURCE \
    --type AWS_LAMBDA \
    --lambda-config lambdaFunctionArn=arn:aws:lambda:ap-northeast-1:000000000000:function:$LAMBDA_FUNK \
    --service-role-arn arn:aws:iam::000000000000:role/lambda-ex

# リゾルバ作成
awslocal appsync create-resolver \
    --api-id $APPSYNC_API_ID \
    --type-name "Query" \
    --field-name "greet" \
    --data-source-name $APPSYNC_DATA_SOURCE \
    --request-mapping-template file://src/golang/appsync_lambda/request-mapping-template.vtl \
    --response-mapping-template file://src/golang/appsync_lambda/response-mapping-template.vtl  \
    --cli-binary-format raw-in-base64-out

# APP_KEY
API_KEY=$(awslocal appsync create-api-key \
    --api-id "$APPSYNC_API_ID" \
    --description "appsync_api_key" \
    --expires $(($(date +%s) + 365*24*60*60)) | jq -r '.apiKey.id')


echo $APPSYNC_API_ID
echo $API_KEY

```


## Gatewayでドメイン固定

```
# 変数
GATEWAY_NAME=AppSyncProxy
GATEWAY_STAGE=dev
DOMAIN=my.graphql.local

# Gatewayの作成
GATEWAY_API_ID=$(awslocal apigatewayv2 create-api \
    --name "$GATEWAY_NAME" \
    --protocol-type "HTTP" | jq -r '.ApiId')

# インテグレーションの作成
awslocal apigatewayv2 create-integration \
    --api-id "$GATEWAY_API_ID" \
    --integration-type "HTTP_PROXY" \
    --integration-uri "http://localhost.localstack.cloud:4566/graphql/$APPSYNC_API_ID" \
    --integration-method "POST" \
    --payload-format-version "1.0"


# ルートの作成
INTEGRATION_ID=$(awslocal apigatewayv2 get-integrations --api-id $GATEWAY_API_ID | jq -r '.Items[0].IntegrationId')
awslocal apigatewayv2 create-route \
    --api-id $GATEWAY_API_ID \
    --route-key "POST /graphql" \
    --target "integration/$INTEGRATION_ID"


# ステージの作成
awslocal apigatewayv2 create-stage \
    --api-id $GATEWAY_API_ID \
    --stage-name $GATEWAY_STAGE

# ドメイン作成
awslocal apigatewayv2 create-domain-name \
    --domain-name $DOMAIN \
    --domain-name-configurations EndpointType=REGIONAL


# ドメインとステージのマッピング
awslocal apigatewayv2 create-api-mapping \
    --domain-name $DOMAIN \
    --api-id $GATEWAY_API_ID \
    --stage $GATEWAY_STAGE \
    --api-mapping-key ""


echo $GATEWAY_API_ID

```










## メモ


```
# 確認
awslocal apigatewayv2 get-apis
awslocal apigatewayv2 get-stages --api-id $GATEWAY_API_ID
awslocal apigatewayv2 get-domain-names
awslocal apigatewayv2 get-integrations --api-id $GATEWAY_API_ID
awslocal apigatewayv2 get-routes --api-id $GATEWAY_API_ID


# リゾルバ一覧
awslocal appsync list-resolvers --api-id $APP_ID --type-name "Query"

# リゾルバ削除
awslocal appsync delete-resolver \
    --api-id $APP_ID \
    --type-name "Query" \
    --field-name "greet"

```