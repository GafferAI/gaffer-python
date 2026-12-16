# SimilarPlayer


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  | 
**name** | **str** |  | 
**evidence** | **float** | How reliable the profile is, based on the open-play minutes behind it. Closer to 1 means more data and a more trustworthy profile. From 0 to 1, rounded to 2 decimals; the same for every trait in the profile. | 
**similarity** | **float** | How alike the two style profiles are, from 0 to 1, rounded to 2 decimals. The score compares how each player differs from the average player. 1 is identical, 0.5 is a typical pair of players, 0.95 is the same player in two samples, and 0 is opposite. | 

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


