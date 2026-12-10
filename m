Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917553;
	b=jrhH3MxnnHbXJ1WuUMX7HSY5yTTcuuF9rsgV8MZc9BrnfD+mi9N5SOwyuIL79vflpVYt
	 2462GwtIuq1G0yg0wVzhuMjs7HWWuhOP5wbFKfEkxw+C0ddmEpxFHlcMa5QU7AY8dCCkW
	 MxNieWGePLfaP03h1kOdux1rwgK0u3g6JYCPsCP5NE0mhVKSEcTnqGCS55+jateZ0htIl
	 DKMPgKjiwaLIrU+IyPPqF5tp/kyMS89Cfbg+QZpNLZJB54li7KW0XzaOzmiRx8hjrKkby
	 okacyWqcUnHb1QXyRNs4DWG3yUXlAGQzqKmufLt6wZSpZU6DowrVNRu9GzZEWNOvm2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917553;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TMFPxyxxVgr6pI8EJ5qEFda5TCnT6IAGrcOITNsqv78=;
	b=Znp9Ej4yMuj4VLabDMIl4lF2au35qp65GTc+ATEby0Ccft5iJHdXs8PPPA1QCOd20RG+
	 UtlB6R9QcU0IJdJrBJQTyFRKmXqUB2Pgyx/l3gw7jHs9Ai85WXqzmZmZvnhSupkwhdRpq
	 K6AHbalgFGbuvdhcK234Lmc1UujtrI6bUJNkRNFfKWBYW6XbZ8SiTrj3W57YPTHCPADaO
	 8NUm95qRdBsPCjFzRAxijxIw7B0DhNnI7889lluwwQ/Aot4qwjLFdtiG2PUfYOi7Q0aFV
	 FqY6fg5/4cmwwfw/lEgCt1R2TBlWI92qFMubWdmz4KzpaHR57j5NoTGGiRt7xkf42ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTLjnp3g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAF9606A32E
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTLjnp3g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B102D1F00936;
	Thu, 10 Dec 2026 15:45:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917552;
	bh=TMFPxyxxVgr6pI8EJ5qEFda5TCnT6IAGrcOITNsqv78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FTLjnp3gsKFkRbP/UjWhbTfKwf+nrKiLt59zkugfuI30HYG+VOc2UDtx4kcda5B0W
	 SgdhZHMlpW3GLNPq519q8gxbmsCG0zdwf1gXz6sLnPjevSVRtRUH5HDWHgRsc6Oun5
	 Cs+p8CyqGt0cgoNVOPtXTVgtZWzQVwkhGTU4vg4npOMfciCV2hx1nHJqZQGoTjjNXk
	 EQkIBiGD8fYlIsRP4PBDdkNZyGm+tZLUEYsiakir/O1AjYhsvPp9vtsqPhkKtI8ACM
	 k6hIyKRK+bjfSod3OEMLZHppKcA64Osk8w2OX9TFpCn2VXg1QzvCwRVurcWhnH6nQt
	 /VA9cX+18QADQ==
Message-ID: <sashiko-outbox-261499@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/13] perf vendor events arm64: Update N3 events and
 metrics
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-perf-c1-events-v1-3-cd73d5864fa1@linaro.org>
References: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
 <20261210-james-perf-c1-events-v1-3-cd73d5864fa1@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:45:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf vendor events arm64: contradictory STALL_SLOT_BACKEND
  description on N3
--

commit a6b9dd1f7ae6f0c9122c61d3b3813d921057b452
Author: James Clark <james.clark@linaro.org>

perf vendor events arm64: Update N3 events and metrics

This commit updates the Neoverse N3 PMU event and metric descriptions from
the telemetry-solution repository.

> diff --git a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/stall.json =
b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/stall.json
> index 51cda27880b9b..003de6d77002b 100644
> --- a/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/stall.json
> +++ b/tools/perf/pmu-events/arch/arm64/arm/neoverse-n3/stall.json

[ ... ]

>      {
>          "ArchStdEvent": "STALL_SLOT_BACKEND",
> -        "PublicDescription": "Counts slots per cycle in which no operati=
ons are sent from the rename unit to the backend due to backend resource co=
nstraints. STALL_BACKEND counts during the cycle when STALL_SLOT_BACKEND co=
unts at least 1."
> +        "PublicDescription": "Counts slots per cycle in which no operati=
ons are sent from the rename unit to the backend due to backend resource co=
nstraints. STALL_BACKEND counts during the cycle when STALL_SLOT_BACKEND co=
unts at least 1. STALL_BACKEND counts during the cycle when STALL_SLOT_BACK=
END is SLOTS"
>      },

[Severity: Low]
Does this STALL_SLOT_BACKEND description now contradict itself?  It keeps
"STALL_BACKEND counts during the cycle when STALL_SLOT_BACKEND counts at
least 1." and appends "STALL_BACKEND counts during the cycle when
STALL_SLOT_BACKEND is SLOTS".

The STALL_BACKEND entry in stall.json states that all backend slots were
empty when it counts, and metrics.json uses 5 slots per cycle on Neoverse N=
3,
so perf list will show conflicting documentation.  This likely needs to be
reconciled upstream in telemetry-solution and regenerated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-perf=
-c1-events-v1-0-cd73d5864fa1@linaro.org?part=3D3
