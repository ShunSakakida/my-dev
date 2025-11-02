import json

def lambda_handler(event, context):
    print("=== Target Lambda Triggered ===")
    print(json.dumps(event, indent=2, ensure_ascii=False))

    # event は {"items": [...]} の形式
    items = event.get("items", [])
    if not items:
        print("⚠️ No items found in event.")
        return {"message": "No items to process"}

    for item in items:
        pk = item.get("PK")
        sk = item.get("SK")
        age = item.get("Age")
        group = item.get("AgeGroup")
        enriched_at = item.get("EnrichedAt")

        print(f"PK={pk}, SK={sk}, Age={age}, Group={group}, EnrichedAt={enriched_at}")

    return {"status": "success", "processed": len(items)}