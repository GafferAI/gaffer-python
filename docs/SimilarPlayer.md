# SimilarPlayer


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  | 
**name** | **str** |  | 
**similarity** | **float** | The average of the rounded &#x60;similarity&#x60; of each group used, from 0 to 1, rounded to 2 decimals. Each group counts equally, however many traits it has. Groups with a null &#x60;similarity&#x60; do not count. | 
**missing** | **List[str]** | The traits that should count but do not, because we have no value for this player or for the player you compare with. The match is based on the other traits. Empty when every trait counts. | 
**groups** | [**Dict[str, GroupSimilarity]**](GroupSimilarity.md) | The match in each group used, by group. | 

## Example

```python
from gaffer.models.similar_player import SimilarPlayer

# TODO update the JSON string below
json = "{}"
# create an instance of SimilarPlayer from a JSON string
similar_player_instance = SimilarPlayer.from_json(json)
# print the JSON string representation of the object
print(SimilarPlayer.to_json())

# convert the object into a dict
similar_player_dict = similar_player_instance.to_dict()
# create an instance of SimilarPlayer from a dict
similar_player_from_dict = SimilarPlayer.from_dict(similar_player_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


