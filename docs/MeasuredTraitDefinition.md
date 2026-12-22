# MeasuredTraitDefinition


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**key** | **str** | The key used in &#x60;traits&#x60; maps. | 
**name** | **str** | Display name of the trait. | 
**description** | **str** | What the trait measures. | 
**unit** | **str** | The unit of the trait&#39;s values, metric where it applies, e.g. \&quot;km/h\&quot;. Null when the trait has no unit. | 
**deprecated** | **bool** | True when the trait will be removed; stop relying on it. | 

## Example

```python
from gaffer.models.measured_trait_definition import MeasuredTraitDefinition

# TODO update the JSON string below
json = "{}"
# create an instance of MeasuredTraitDefinition from a JSON string
measured_trait_definition_instance = MeasuredTraitDefinition.from_json(json)
# print the JSON string representation of the object
print(MeasuredTraitDefinition.to_json())

# convert the object into a dict
measured_trait_definition_dict = measured_trait_definition_instance.to_dict()
# create an instance of MeasuredTraitDefinition from a dict
measured_trait_definition_from_dict = MeasuredTraitDefinition.from_dict(measured_trait_definition_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


