# Trait


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**value** | **float** | Placed on -1–1 against a fixed reference built from every player in the dataset, whatever your license covers: 1 is the end the trait&#39;s &#x60;name&#x60; describes, -1 the end its &#x60;low_name&#x60; describes. The reference changes only with a new model version. Rounded to 2 decimals. | 

## Example

```python
from gaffer.models.trait import Trait

# TODO update the JSON string below
json = "{}"
# create an instance of Trait from a JSON string
trait_instance = Trait.from_json(json)
# print the JSON string representation of the object
print(Trait.to_json())

# convert the object into a dict
trait_dict = trait_instance.to_dict()
# create an instance of Trait from a dict
trait_from_dict = Trait.from_dict(trait_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


