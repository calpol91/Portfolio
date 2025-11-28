import azure.functions as func
from azure.cosmosdb.table.tableservice import TableService
import os
import logging
import json

def main(req: func.HttpRequest) -> func.HttpResponse:
    version = os.getenv("APP_VERSION", "unknown")
    logging.info("Function triggered")
    
    try:
        account_name = os.environ['COSMOS_ACCOUNT_NAME']
        account_key = os.environ['COSMOS_ACCOUNT_KEY']
        table_name = os.environ['COSMOS_TABLE_NAME']

        table_service = TableService(
            account_name=account_name,
            account_key=account_key,
            endpoint_suffix="cosmos.azure.com:443"
        )
        
        entity = table_service.get_entity(table_name, 'Visitors', 'Counter')
        entity['Count'].value += 1
        table_service.update_entity(table_name, entity)
        
        response_data = {
            "visitor_count": entity['Count'].value,
            "version": version
        }

        return func.HttpResponse(
            body=json.dumps(response_data),
            status_code=200,
            mimetype="application/json"
        )
    
    except Exception as e:
        logging.error(f"Error: {str(e)}")
        return func.HttpResponse(
            body=json.dumps({"error": str(e)}),
            status_code=500,
            mimetype="application/json"
        )