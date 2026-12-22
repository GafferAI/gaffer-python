from __future__ import annotations

import os

from typing_extensions import Self

from gaffer import aio
from gaffer.api.behaviour_api import BehaviourApi
from gaffer.api.clubs_api import ClubsApi
from gaffer.api.competitions_api import CompetitionsApi
from gaffer.api.health_api import HealthApi
from gaffer.api.physical_api import PhysicalApi
from gaffer.api.players_api import PlayersApi
from gaffer.api.profiles_api import ProfilesApi
from gaffer.api.similarity_api import SimilarityApi
from gaffer.api.style_api import StyleApi
from gaffer.api_client import ApiClient
from gaffer.configuration import Configuration
from gaffer.exceptions import ApiValueError


def _resolve(api_key: str | None, base_url: str | None) -> tuple[str, str | None]:
    api_key = api_key or os.environ.get("GAFFER_API_KEY")
    if not api_key:
        raise ApiValueError(
            "Pass api_key= or set the GAFFER_API_KEY environment variable."
        )
    base_url = base_url or os.environ.get("GAFFER_BASE_URL")
    if base_url:
        base_url = base_url.rstrip("/")
    return api_key, base_url


class Gaffer:
    def __init__(self, api_key: str | None = None, base_url: str | None = None) -> None:
        api_key, base_url = _resolve(api_key, base_url)
        configuration = Configuration(host=base_url)
        configuration.api_key["apiToken"] = api_key
        self.api_client = ApiClient(configuration)
        self.players = PlayersApi(self.api_client)
        self.clubs = ClubsApi(self.api_client)
        self.competitions = CompetitionsApi(self.api_client)
        self.style = StyleApi(self.api_client)
        self.behaviour = BehaviourApi(self.api_client)
        self.physical = PhysicalApi(self.api_client)
        self.similarity = SimilarityApi(self.api_client)
        self.profiles = ProfilesApi(self.api_client)
        self.health = HealthApi(self.api_client)


class AsyncGaffer:
    def __init__(self, api_key: str | None = None, base_url: str | None = None) -> None:
        api_key, base_url = _resolve(api_key, base_url)
        configuration = aio.Configuration(host=base_url)
        configuration.api_key["apiToken"] = api_key
        self.api_client = aio.ApiClient(configuration)
        self.players = aio.PlayersApi(self.api_client)
        self.clubs = aio.ClubsApi(self.api_client)
        self.competitions = aio.CompetitionsApi(self.api_client)
        self.style = aio.StyleApi(self.api_client)
        self.behaviour = aio.BehaviourApi(self.api_client)
        self.physical = aio.PhysicalApi(self.api_client)
        self.similarity = aio.SimilarityApi(self.api_client)
        self.profiles = aio.ProfilesApi(self.api_client)
        self.health = aio.HealthApi(self.api_client)

    async def close(self) -> None:
        await self.api_client.close()

    async def __aenter__(self) -> Self:
        return self

    async def __aexit__(self, *exc: object) -> None:
        await self.close()
