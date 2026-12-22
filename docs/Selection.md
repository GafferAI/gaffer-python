# Selection

What the comparison used.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**include** | **List[str]** | The &#x60;include&#x60; values from the request. When the request has neither &#x60;include&#x60; nor &#x60;opposite&#x60;, the groups that were used. | 
**opposite** | **List[str]** | The &#x60;opposite&#x60; values from the request. Always present on /v1/players/{id}/similar, empty when there are none; absent when you compare two players. | [optional] 
**exclude** | **List[str]** | The &#x60;exclude&#x60; values from the request; empty when there are none. | 

## Example

```python
from gaffer.models.selection import Selection

# TODO update the JSON string below
json = "{}"
# create an instance of Selection from a JSON string
selection_instance = Selection.from_json(json)
# print the JSON string representation of the object
print(Selection.to_json())

# convert the object into a dict
selection_dict = selection_instance.to_dict()
# create an instance of Selection from a dict
selection_from_dict = Selection.from_dict(selection_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


