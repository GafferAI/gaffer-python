# Pagination


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**total** | **int** | Number of matches across all pages. | 
**limit** | **int** | The limit applied, including the default when none was given. | 
**offset** | **int** | The offset applied. | 
**has_more** | **bool** | True when &#x60;offset&#x60; plus the number of items in &#x60;data&#x60; is less than &#x60;total&#x60;. | 

## Example

```python
from gaffer.models.pagination import Pagination

# TODO update the JSON string below
json = "{}"
# create an instance of Pagination from a JSON string
pagination_instance = Pagination.from_json(json)
# print the JSON string representation of the object
print(Pagination.to_json())

# convert the object into a dict
pagination_dict = pagination_instance.to_dict()
# create an instance of Pagination from a dict
pagination_from_dict = Pagination.from_dict(pagination_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


