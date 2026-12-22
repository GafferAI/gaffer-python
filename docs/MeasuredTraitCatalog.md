# MeasuredTraitCatalog


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**data** | [**List[MeasuredTraitDefinition]**](MeasuredTraitDefinition.md) |  | 

## Example

```python
from gaffer.models.measured_trait_catalog import MeasuredTraitCatalog

# TODO update the JSON string below
json = "{}"
# create an instance of MeasuredTraitCatalog from a JSON string
measured_trait_catalog_instance = MeasuredTraitCatalog.from_json(json)
# print the JSON string representation of the object
print(MeasuredTraitCatalog.to_json())

# convert the object into a dict
measured_trait_catalog_dict = measured_trait_catalog_instance.to_dict()
# create an instance of MeasuredTraitCatalog from a dict
measured_trait_catalog_from_dict = MeasuredTraitCatalog.from_dict(measured_trait_catalog_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


