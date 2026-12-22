# GroupSimilarity


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**similarity** | **float** | How alike the two players are in this group, from 0 to 1, rounded to 2 decimals. The score compares how each player differs from the average player, on the traits that count. On the whole group, 1 is identical, 0.5 is a typical pair of players, 0.95 is the same player in two samples, and 0 is opposite. Where &#x60;opposite&#x60; applies, the player&#39;s values are reversed first, so 1 is always the best match for the request. Traits without a value for one of the players do not count; null when no trait is left. | 
**evidence** | **float** | How reliable the player&#39;s traits are, based on the minutes behind them: minutes in view for &#x60;physical&#x60;, open-play minutes for the other groups. Closer to 1 means more data. From 0 to 1, rounded to 2 decimals; the same for every trait in the group. | 

## Example

```python
from gaffer.models.group_similarity import GroupSimilarity

# TODO update the JSON string below
json = "{}"
# create an instance of GroupSimilarity from a JSON string
group_similarity_instance = GroupSimilarity.from_json(json)
# print the JSON string representation of the object
print(GroupSimilarity.to_json())

# convert the object into a dict
group_similarity_dict = group_similarity_instance.to_dict()
# create an instance of GroupSimilarity from a dict
group_similarity_from_dict = GroupSimilarity.from_dict(group_similarity_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


