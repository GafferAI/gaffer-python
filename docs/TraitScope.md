# TraitScope

The seasons, clubs and competitions whose matches the traits were built from.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**seasons** | **List[str]** | Newest first, in the same order as &#x60;history&#x60;. | 
**clubs** | [**List[Club]**](Club.md) | Ordered by id. | 
**competitions** | [**List[Competition]**](Competition.md) | Ordered by id. | 

## Example

```python
from gaffer.models.trait_scope import TraitScope

# TODO update the JSON string below
json = "{}"
# create an instance of TraitScope from a JSON string
trait_scope_instance = TraitScope.from_json(json)
# print the JSON string representation of the object
print(TraitScope.to_json())

# convert the object into a dict
trait_scope_dict = trait_scope_instance.to_dict()
# create an instance of TraitScope from a dict
trait_scope_from_dict = TraitScope.from_dict(trait_scope_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


