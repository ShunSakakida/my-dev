## メモ

```
echo $APPSYNC_API_ID
echo $API_KEY
echo $GATEWAY_API_ID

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