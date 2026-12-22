# Gaffer Python SDK

The Gaffer Python SDK gives typed access to the [Gaffer API](https://gaffer.team) from Python 3.9+.
Every response is a [Pydantic](https://docs.pydantic.dev) model, so your editor knows each field.

## Installation

```sh
pip install git+https://github.com/GafferAI/gaffer-python.git
```

Pin a release so upgrades happen when you choose:

```sh
pip install git+https://github.com/GafferAI/gaffer-python.git@v1.0.0
```

In a `requirements.txt` or `pyproject.toml` dependency list, the same pin reads
`gaffer @ git+https://github.com/GafferAI/gaffer-python.git@v1.0.0`. With uv, use
`uv add git+https://github.com/GafferAI/gaffer-python.git --tag v1.0.0`.

## Usage

```python
from gaffer import Gaffer

client = Gaffer()  # reads GAFFER_API_KEY from the environment

players = client.players.search_players(name="ngolo")
for player in players.data:
    print(player.id, player.name)

style = client.style.get_player_style(players.data[0].id)
wide = style.traits.get("wide_attacker")
if wide:
    print(wide.value)
```

Traits are added and removed over time, so read them with `.get` and handle keys you don't
know. `client.style.list_style_traits()` returns the current set.

Behaviour and physical traits work in the same way. They are measured in their own unit and come
with a percentile. Both are `None` when there is no value for the player:

```python
physical = client.physical.get_player_physical(players.data[0].id)
speed = physical.traits.get("top_speed")
if speed and speed.value is not None:
    print(speed.value, speed.unit, speed.percentile)
```

You can also pass the key directly with `Gaffer(api_key="...")`. Keep it out of source control;
an environment variable or a secrets manager is the safer place for it.

The client calls `https://api.gaffer.team`. To use another host, pass `base_url` or set `GAFFER_BASE_URL`.

## Async usage

Use `AsyncGaffer` and `await` each call. It takes the same arguments as `Gaffer`, has the same
methods, and gives the same models and API exceptions:

```python
import asyncio

from gaffer import AsyncGaffer


async def main() -> None:
    async with AsyncGaffer() as client:
        players = await client.players.search_players(name="ngolo")
        print(players.data[0].name)


asyncio.run(main())
```

`async with` closes the client's connections when the block ends. If you keep a client around
instead, call `await client.close()` when you are done with it.

Requests on one client can run concurrently:

```python
async with AsyncGaffer() as client:
    profiles = await asyncio.gather(
        *(client.style.get_player_style(player_id) for player_id in [101, 102, 103])
    )
```

## Endpoints

| Method | Endpoint |
| --- | --- |
| `client.players.search_players(name, limit, offset)` | `GET /v1/players` |
| `client.players.get_player(id)` | `GET /v1/players/{id}` |
| `client.clubs.search_clubs(name, limit, offset)` | `GET /v1/clubs` |
| `client.competitions.list_competitions(coverage, limit, offset)` | `GET /v1/competitions` |
| `client.competitions.get_competition(id)` | `GET /v1/competitions/{id}` |
| `client.style.get_player_style(id, season, club_id)` | `GET /v1/players/{id}/style` |
| `client.style.list_style_traits()` | `GET /v1/style/traits` |
| `client.behaviour.get_player_behaviour(id, season, club_id)` | `GET /v1/players/{id}/behaviour` |
| `client.behaviour.list_behaviour_traits()` | `GET /v1/behaviour/traits` |
| `client.physical.get_player_physical(id, season, club_id)` | `GET /v1/players/{id}/physical` |
| `client.physical.list_physical_traits()` | `GET /v1/physical/traits` |
| `client.similarity.get_similar_players(id, include, opposite, exclude, limit, min_evidence)` | `GET /v1/players/{id}/similar` |
| `client.similarity.compare_players(id, other_id, include, exclude)` | `GET /v1/players/{id}/compare/{other_id}` |
| `client.profiles.list_profiles(limit, offset)` | `GET /v1/profiles` |
| `client.profiles.create_profile(body)` | `POST /v1/profiles` |
| `client.profiles.get_profile(profile_id)` | `GET /v1/profiles/{profile_id}` |
| `client.profiles.update_profile(profile_id, body)` | `PUT /v1/profiles/{profile_id}` |
| `client.profiles.delete_profile(profile_id)` | `DELETE /v1/profiles/{profile_id}` |
| `client.profiles.search_profile_players(profile_id, season, competition_id, limit, min_evidence)` | `GET /v1/profiles/{profile_id}/players` |
| `client.profiles.compare_player_with_profile(profile_id, player_id, season, competition_id)` | `GET /v1/profiles/{profile_id}/players/{player_id}` |
| `client.profiles.search_players_by_targets(body, season, competition_id, limit, min_evidence)` | `POST /v1/profiles/search` |
| `client.health.get_health()` | `GET /health` |

Each parameter and response field is described in [`docs/`](docs): start from
[PlayersApi](docs/PlayersApi.md), [ClubsApi](docs/ClubsApi.md),
[CompetitionsApi](docs/CompetitionsApi.md), [StyleApi](docs/StyleApi.md),
[BehaviourApi](docs/BehaviourApi.md), [PhysicalApi](docs/PhysicalApi.md),
[SimilarityApi](docs/SimilarityApi.md), [ProfilesApi](docs/ProfilesApi.md) and
[HealthApi](docs/HealthApi.md).

### Pagination

The player, club, competition and profile lists take `limit` (1–100) and `offset`, and return a `pagination` block:

```python
offset = 0
while True:
    page = client.players.search_players(name="silva", limit=100, offset=offset)
    for player in page.data:
        print(player.name)
    if not page.pagination.has_more:
        break
    offset += page.pagination.limit
```

### Player ids from other providers

Endpoints that take a player id also accept an id from another provider via `id_source`:

```python
from gaffer import ExternalSource

player = client.players.get_player(5001, id_source=ExternalSource.TRANSFERMARKT)
```

### Seasons and clubs

By default a player's traits cover the player's last finished season and the season in progress.
Choose other seasons with `season`, or narrow it to one club with `club_id`:

```python
style = client.style.get_player_style(101, season=["2023/24", "2024/25"])
style = client.style.get_player_style(101, club_id=11)
```

The behaviour and physical methods take the same arguments. `client.clubs.search_clubs(name="...")`
finds the id of a club.

### Similar players

`get_similar_players` ranks the players most like one player, and `compare_players` puts two players
side by side. By default both use every group in your
license that has enough data, out of style, behaviour and physical; `selection.include` shows which. Choose groups or single
traits with `include` and `exclude`, and search for the opposite with `opposite`:

```python
similar = client.similarity.get_similar_players(
    101, include=["style", "physical.top_speed"], opposite=["style.wide_attacker"]
)
for match in similar.data:
    print(match.name, match.similarity, match.missing)

comparison = client.similarity.compare_players(101, 102, include=["style"])
print(comparison.similarity)  # None when no trait has a value for both players
if comparison.groups.style:
    for key, trait in comparison.groups.style.traits.items():
        print(key, trait.value, trait.other_value, trait.contribution)
```

### Profiles

A profile describes the kind of player you look for, with a target on each trait that matters.
Style targets are a `value` from -1 to 1. Behaviour and physical targets are a `percentile` from 0 to 1:

```python
from gaffer import MeasuredTarget, ProfileInput, ProfileTargets, StyleTarget

profile = client.profiles.create_profile(
    ProfileInput(
        name="Fast wide attacker",
        targets=ProfileTargets(
            style={"wide_attacker": StyleTarget(value=0.8)},
            physical={"top_speed": MeasuredTarget(percentile=0.9)},
        ),
    )
)
matches = client.profiles.search_profile_players(profile.id, season=["2024/25"], limit=10)
for match in matches.data:
    print(match.name, match.distance)

comparison = client.profiles.compare_player_with_profile(profile.id, 101)
print(comparison.distance)  # None when the player has no value for any target
```

The search gives the nearest players first; a `distance` of 0 is an exact match. Profiles belong to
your account, so every API key of the account can read, change and delete them. `update_profile`
replaces the name and all targets, so send the whole profile:

```python
profile.targets.style["wide_attacker"] = StyleTarget(value=0.6)
client.profiles.update_profile(profile.id, ProfileInput(name=profile.name, targets=profile.targets))
```

To search without saving a profile, pass the targets to `search_players_by_targets`:

```python
from gaffer import ProfileSearchInput

matches = client.profiles.search_players_by_targets(
    ProfileSearchInput(targets=ProfileTargets(style={"wide_attacker": StyleTarget(value=0.8)}))
)
```

## Handling errors

A non-2xx response raises a subclass of `gaffer.ApiException`. The parsed
[problem details](https://www.rfc-editor.org/rfc/rfc9457) are on `e.data`:

```python
import gaffer

try:
    client.style.get_player_style(101)
except gaffer.NotFoundException as e:
    if e.data:  # None when the body is not problem details, such as a proxy's error page
        print(e.data.type, e.data.detail)
except gaffer.ApiException as e:
    print(e.status, e.data)
```

| Status | Exception |
| --- | --- |
| 400 | `BadRequestException` |
| 401 | `UnauthorizedException` |
| 403 | `ForbiddenException` |
| 404 | `NotFoundException` |
| 409 | `ConflictException` |
| 429 | `ApiException` |
| 5xx | `ServiceException` |

Invalid arguments, such as a one-letter name or a `limit` above 100, raise a
`pydantic.ValidationError` before any request is sent. An unknown `id_source` or `coverage` comes back
from the API as a `BadRequestException`.

A timeout or a lost connection is not an `ApiException`: `Gaffer` raises a `urllib3.exceptions.HTTPError`
and `AsyncGaffer` an `httpx.HTTPError`.

### Rate limits

A 429 response carries `Retry-After`, the number of seconds to wait:

```python
import time

try:
    page = client.players.search_players(name="silva")
except gaffer.ApiException as e:
    if e.status != 429:
        raise
    time.sleep(int(e.headers["Retry-After"]))
    page = client.players.search_players(name="silva")
```

Every response to a request with a valid key, except `/health`, also carries `X-RateLimit-Limit`, `X-RateLimit-Remaining` and `X-RateLimit-Reset`.
Read them through the `_with_http_info` variant of any method:

```python
response = client.players.search_players_with_http_info(name="silva")
print(response.headers["X-RateLimit-Remaining"])
players = response.data
```

### Timeouts

Pass `_request_timeout` in seconds to any method, either one number or a `(connect, read)` pair.
The number limits each step, such as connecting or waiting for data, and not the whole call:

```python
client.players.search_players(name="silva", _request_timeout=10)
```

## Requirements

Python 3.9 or newer.

## License

[MIT](LICENSE)
