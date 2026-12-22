# StyleTarget


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**value** | **float** | 1 is the end the trait&#39;s &#x60;name&#x60; describes, -1 the end its &#x60;low_name&#x60; describes. We round it to 2 decimals. | 

## Example

```python
from gaffer.models.style_target import StyleTarget

# TODO update the JSON string below
json = "{}"
# create an instance of StyleTarget from a JSON string
style_target_instance = StyleTarget.from_json(json)
# print the JSON string representation of the object
print(StyleTarget.to_json())

# convert the object into a dict
style_target_dict = style_target_instance.to_dict()
# create an instance of StyleTarget from a dict
style_target_from_dict = StyleTarget.from_dict(style_target_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


