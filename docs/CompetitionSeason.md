# CompetitionSeason


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**season** | **str** | The value to use as &#x60;season&#x60; on other endpoints. | 
**current** | **bool** | True while the season is in progress. | 

## Example

```python
from gaffer.models.competition_season import CompetitionSeason

# TODO update the JSON string below
json = "{}"
# create an instance of CompetitionSeason from a JSON string
competition_season_instance = CompetitionSeason.from_json(json)
# print the JSON string representation of the object
print(CompetitionSeason.to_json())

# convert the object into a dict
competition_season_dict = competition_season_instance.to_dict()
# create an instance of CompetitionSeason from a dict
competition_season_from_dict = CompetitionSeason.from_dict(competition_season_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


