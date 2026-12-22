# Problem


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | **str** | Stable identifier to branch on; each error response lists its type. New types may be added, so fall back to &#x60;status&#x60; for types you don&#39;t know. | 
**title** | **str** |  | 
**status** | **int** |  | 
**detail** | **str** |  | [optional] 
**instance** | **str** |  | [optional] 
**invalid_params** | [**List[ProblemInvalidParamsInner]**](ProblemInvalidParamsInner.md) | Present on invalid-parameter errors; one entry per rejected parameter or body field, such as &#x60;targets.style.wide_attacker&#x60;. | [optional] 

## Example

```python
from gaffer.models.problem import Problem

# TODO update the JSON string below
json = "{}"
# create an instance of Problem from a JSON string
problem_instance = Problem.from_json(json)
# print the JSON string representation of the object
print(Problem.to_json())

# convert the object into a dict
problem_dict = problem_instance.to_dict()
# create an instance of Problem from a dict
problem_from_dict = Problem.from_dict(problem_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


