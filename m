Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635065;
	b=IRK7SKQ1YNW4F9A/AoruEkvzQUuNLJJmRNd2OUP7kDbkphRMVtIUHz9k4dR2KZHhCOO1
	 r27gYQVVuEDtubAJCGg0H0WHsuRxplYFkVTiKDrCLKxdjrPaJHYDFGHzP8wnIhqIDaK6+
	 1j9TxBYyafFm0z/P0R1rzDN3sVCq5UgNj6IKsBNCXomTByGgu+gaslbVLWwKIttBUqDfG
	 TAEUCdP2VJ+N1fJbk0EmkbxzdPrR21gh8HBQHh2wUjqGLA2jRzJuMLpM1znvLQMNN6Sm9
	 31WX7YTYKiHjx3CFtfYOAhYB2kqIGS6sPSx+PFvohfB92GVTV5GVRCRDPgzdXRoyIBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635065;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=PfGxlKqTXntOQzrCnzNdo1IoXIPHCJWF9IZCIuqHz2w=;
	b=jlHV3+iCdxO0iTqbGmtXAWfcupNeXrHShxxpjNYNKUCppuCbpaiKsHGoSOuhIYPSsLpd
	 Xqu49ZKOEBIOzJ7H15dtz0KLR/vmAuwqG+qm6ROLRgGUnbxqclgXlT+YBOlOVAXkIlums
	 ZgbCiIm/XITEiKQlNCiE3L5fSLglrRlLtipSIaVXtUg2o7yCpuo0qloYwDypneRCN/4lD
	 yWBjV7KgRNEC6YCZ9RIuvgqAZ1hK6Skdhls3Xv415KFIlVQPMQ8RkwK7sa/eNgoK029Vb
	 wF10pGLg7V4yMxbiyTMW7IXEnpl3JBId8J/UR6QsMbm+F/g3VPz4Wcnj7oFifXcL1AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SR+aV6gV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97EAC606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 09:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SR+aV6gV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 296BA1F00936;
	Mon,  7 Dec 2026 09:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635065;
	bh=PfGxlKqTXntOQzrCnzNdo1IoXIPHCJWF9IZCIuqHz2w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SR+aV6gVtSE3RfxHzoMPVSrfyJKAK07C0oNcEnOAMwvFzFeOWR/50Ed0m3XZx6Nvi
	 QQneimD14uUWd64NOpABtU2Oo6SrpkXhyPbo2MtifYmh+3Y3SdnjzdKH+iuzmavbI2
	 FAEWMWT/QYg0t8BsClY1Ap85hQvp2sTsvrW4ffJKSCy3B5cnJVrkuXqCpijr25BF+m
	 +KFXs9i1R75YmAovfuVOS0mQtCdUEX0FU9ShggGnCsg+S1uTKFCffQKnz+qhqFxubT
	 9dQ9wOu2TMPPklug0lPyfOKWCDK1Of9UtfktTjPbsHv6KaAkZs5El4MsrIwZ0p3ub1
	 cQPJz32CNdiLQ==
Message-ID: <sashiko-outbox-253675@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 00/16] perf sysinfo: Add subcommand to probe and
 summarize PMU capabilities
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043534.1163844-1-irogers@google.com>
References: <20261207043534.1163844-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:17:44 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 16-patch series:

- Patches 1, 3, 5, 6, and 10-12: no issues found.
- Patch 2 ("perf mem-events: Expose PMU init, check, and name fo..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 4 ("perf pmu: Probe supported sample_type flags"): 3 potential
  issues (2 Medium, 1 Low)
- Patch 7 ("perf pmu: Probe execution and AUX area features"): 1
  potential issue (1 Low)
- Patch 8 ("perf pmu: Probe event group size limits"): 3 potential
  issues (1 Medium, 2 Low)
- Patch 9 ("perf pmu: Probe user and interrupt sample register m..."): 2
  potential issues (2 Medium)
- Patch 13 ("perf pmu: Probe branch instruction skid"): 1 potential
  issue (1 Medium)
- Patch 14 ("perf sysinfo: Add sysinfo subcommand"): 6 potential issues
  (2 Medium, 4 Low)
- Patch 15 ("perf docs: Add perf-sysinfo man page"): 1 potential issue
  (1 Low)
- Patch 16 ("perf test: Add perf sysinfo shell test"): 1 potential issue
  (1 Low)

Detailed reviews have been sent as separate replies to patches 2, 4,
7-9, and 13-16.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043534.1163=
844-1-irogers@google.com
