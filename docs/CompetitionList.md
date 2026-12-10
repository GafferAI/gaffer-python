# CompetitionList


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**data** | [**List[Competition]**](Competition.md) |  | 
**pagination** | [**Pagination**](Pagination.md) |  | 

## Example

```python
from gaffer.models.competition_list import CompetitionList

# TODO update the JSON string below
json = "{}"
# create an instance of CompetitionList from a JSON string
competition_list_instance = CompetitionList.from_json(json)
# print the JSON string representation of the object
print(CompetitionList.to_json())

# convert the object into a dict
competition_list_dict = competition_list_instance.to_dict()
# create an instance of CompetitionList from a dict
competition_list_from_dict = CompetitionList.from_dict(competition_list_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


