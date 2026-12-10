# TraitCatalog


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**data** | [**List[TraitDefinition]**](TraitDefinition.md) |  | 

## Example

```python
from gaffer.models.trait_catalog import TraitCatalog

# TODO update the JSON string below
json = "{}"
# create an instance of TraitCatalog from a JSON string
trait_catalog_instance = TraitCatalog.from_json(json)
# print the JSON string representation of the object
print(TraitCatalog.to_json())

# convert the object into a dict
trait_catalog_dict = trait_catalog_instance.to_dict()
# create an instance of TraitCatalog from a dict
trait_catalog_from_dict = TraitCatalog.from_dict(trait_catalog_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


