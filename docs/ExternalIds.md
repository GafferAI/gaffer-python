# ExternalIds

The player's id at each provider we link to. Providers without a link are absent.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**smrtstats** | **int** |  | [optional] 
**transfermarkt** | **int** |  | [optional] 
**sofascore** | **int** |  | [optional] 
**statsbomb** | **int** |  | [optional] 
**wyscout** | **int** |  | [optional] 
**impect** | **int** |  | [optional] 

## Example

```python
from gaffer.models.external_ids import ExternalIds

# TODO update the JSON string below
json = "{}"
# create an instance of ExternalIds from a JSON string
external_ids_instance = ExternalIds.from_json(json)
# print the JSON string representation of the object
print(ExternalIds.to_json())

# convert the object into a dict
external_ids_dict = external_ids_instance.to_dict()
# create an instance of ExternalIds from a dict
external_ids_from_dict = ExternalIds.from_dict(external_ids_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


