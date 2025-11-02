import json
from datetime import datetime

def lambda_handler(event, context):
    # event は list で渡される
    records = event if isinstance(event, list) else [event]
    results = []

    for record in records:
        if record.get("eventName") != "INSERT":
            continue

        new_image = record.get("dynamodb", {}).get("NewImage", {})
        pk = new_image.get("PK", {}).get("S")
        sk = new_image.get("SK", {}).get("S")
        age_str = new_image.get("Age", {}).get("S")

        try:
            age = int(age_str)
        except (TypeError, ValueError):
            age = None

        result = {
            "PK": pk,
            "SK": sk,
            "Age": age,
            "AgeGroup": "Adult" if age and age >= 20 else "Minor",
            "EnrichedAt": datetime.now().isoformat()
        }
        results.append(result)

    print("=== Enriched Items ===")
    print(json.dumps(results, indent=2, ensure_ascii=False))

    # EventBridge Pipes expects valid JSON (not stringified)
    return {"items": results}