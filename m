Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207971;
	b=0s9mvqObY0y1dgXUJlH5XQ3qQINPg/6xgfvQnKubfzcifSCgtgGnfTSctpYsJogL0uaG
	 IU2eIW6qPU/dceXn0hjHJG1zB62Wr2/L9kAy/gTekMDB2DxHQa08sCHtiUHgyrfP7f0sh
	 oUClh2njNRqbLIsTynZ+X/DJYc+ILD9fTcyNfRqVqlpBwJ46Dv+EKipKYo3DeNygFxRzh
	 BOKs6CvqVrhmobuKt9e05e30mpPar9WOvOnOIyZM0GkmH+BrReBfgt20bNf2jJPE1adAc
	 TIZgdlPszOdanJgVZRhmpEDnLWWiWyXsypBvPIJzpDHoVo9n7PrhbNVFjKJyfkjRUew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207971;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xMxbia5dfGxc3dSZrUsYVEJDhPYHEMX1k9uSkR0aXKs=;
	b=XC7vEpyLD5MMzwrs0KY5VHE6IsD9A5WG1thkr4d/w/ZLbwD7FCOEXMyFD5Tg4RpB1RzC
	 zSVSpoLNtdsJkDHgmoN5KvZLF6qjEAyjxPqy3apbjVYdKBxdJnlmZOAylx3vRcfYVRPIB
	 ysq8nV5XDB3ImMGQV9+L5vNO7NRux98tDa4MKLlCyYpBKL7NoF2gMwTX8B5dHNVQXevmp
	 wQZlqKB6A4kZJFwOBZD0orxUG9/+MdGpakoUUvOK38LCEMY32Hu93Co3XiyOcrLktzN33
	 me+GiUWMJoua0vTwAlMJetq/JSKOskkdPN3EYslrIzOzLET632uxmuWLlwzbGSGFEww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4Cd4CiW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DBE606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 00:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4Cd4CiW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049B51F00936;
	Mon, 14 Dec 2026 00:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797207971;
	bh=xMxbia5dfGxc3dSZrUsYVEJDhPYHEMX1k9uSkR0aXKs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k4Cd4CiW/Me2mjW8az3DmUCxtyXNm7g0PfTM2KcvkgYAc61AiJ9zyuy6VQFkjcT/l
	 h2yS5oRjsxpiJSrXKs0i8sNJlC41MvvVroxWwqJXNuNqBJAtkv0p9fjyTRc1wb+WbV
	 8UVqLFGEw1bxpR7uXrNrLAVEM9pPiJ1p8QNIx0Ka8Y7XqntWRA/k/Ns2mOgvhkLFVz
	 tXyTuQ4JzfmFFZ9pEgHywmwT6Jymw9FUtxsvgaem0DedEj60xmuYNXstf3KzYRxNeG
	 ZWS97RnnlFy00OTKHnJZGVT6NuttDTIwWsc8ynDV+9DivEUvqQoznAmA5ovq2k4N4v
	 6yRfLVjiLkCzA==
Message-ID: <sashiko-outbox-267515@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 00/26] perf dso: Per-binary-type DSO data cache for
 lazy symbols
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214000421.407395-1-namhyung@kernel.org>
References: <20261214000421.407395-1-namhyung@kernel.org>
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
Date: Mon, 14 Dec 2026 00:26:10 +0000

Sashiko has finished reviewing this 26-patch series:

- Patches 1-8, 10, 12-23, and 26: no issues found.
- Patch 9 ("perf dso: Add dso__data_is_open() helper"): 1 potential
  issue (1 Low)
- Patch 11 ("perf dso: Maintain separate fd and cache per binary..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 24 ("perf symbols: Use dso data cache in dso__load_symbol..."):
  3 potential issues (2 Medium, 1 Low)
- Patch 25 ("perf dso: Free symtab data cache in dso__named_symbo..."):
  2 potential issues (2 Low)

Detailed reviews have been sent as separate replies to patches 9, 11,
24, and 25.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214000421.4073=
95-1-namhyung@kernel.org
