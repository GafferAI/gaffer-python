# PlayerComparison


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**player_id** | **int** |  | 
**other_id** | **int** |  | 
**selection** | [**Selection**](Selection.md) |  | 
**similarity** | **float** | The overall similarity. Null when the players have no trait with a value for both. | 
**groups** | [**PlayerComparisonGroups**](PlayerComparisonGroups.md) |  | 

## Example

```python
from gaffer.models.player_comparison import PlayerComparison

# TODO update the JSON string below
json = "{}"
# create an instance of PlayerComparison from a JSON string
player_comparison_instance = PlayerComparison.from_json(json)
# print the JSON string representation of the object
print(PlayerComparison.to_json())

# convert the object into a dict
player_comparison_dict = player_comparison_instance.to_dict()
# create an instance of PlayerComparison from a dict
player_comparison_from_dict = PlayerComparison.from_dict(player_comparison_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


