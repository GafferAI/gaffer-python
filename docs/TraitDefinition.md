# TraitDefinition


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**key** | **str** | The key used in &#x60;traits&#x60; maps, e.g. &#x60;wide_attacker&#x60;. | 
**name** | **str** | Display name of the high end, e.g. \&quot;Wide attacker\&quot;: what a value near 1 means. | 
**low_name** | **str** | Display name of the low end, e.g. \&quot;Box striker\&quot;: what a value near -1 means. | 
**description** | **str** | What the trait measures. | 
**deprecated** | **bool** | True when the trait will be removed; stop relying on it. | 

## Example

```python
from gaffer.models.trait_definition import TraitDefinition

# TODO update the JSON string below
json = "{}"
# create an instance of TraitDefinition from a JSON string
trait_definition_instance = TraitDefinition.from_json(json)
# print the JSON string representation of the object
print(TraitDefinition.to_json())

# convert the object into a dict
trait_definition_dict = trait_definition_instance.to_dict()
# create an instance of TraitDefinition from a dict
trait_definition_from_dict = TraitDefinition.from_dict(trait_definition_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


