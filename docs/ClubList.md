# ClubList


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**data** | [**List[Club]**](Club.md) |  | 
**pagination** | [**Pagination**](Pagination.md) |  | 

## Example

```python
from gaffer.models.club_list import ClubList

# TODO update the JSON string below
json = "{}"
# create an instance of ClubList from a JSON string
club_list_instance = ClubList.from_json(json)
# print the JSON string representation of the object
print(ClubList.to_json())

# convert the object into a dict
club_list_dict = club_list_instance.to_dict()
# create an instance of ClubList from a dict
club_list_from_dict = ClubList.from_dict(club_list_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


