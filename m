Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585682;
	b=oexVWl/Od1RHlf9I6HmPJq0rcUzaaffZoDbM0emsbv7rqMSYRKttFgH5mi2XcEdZK9uR
	 RymagZ9neyL9MIEZOehSXf+pbXKMNaqgVizk7nrKCaJP4wrFf/pF0H0G82Y12bmEyoqWB
	 XrGX9hu1Slyuks+1W59fX7Vq0cXfsO2JFLq7KZmwQDUMFUViaFhVjSmnR4METDBGB8YUr
	 5F6cPgb2To8Dr/Ev3Qzp5qS2ELaObvwXcn6rHjlX1P/9s7IImaKYKqcX6AuQmcpWZTWyZ
	 xNZ0mtmk833hI/NLiV9p59T35RH9i+fHQ37vG7IA/7EcanfDwE61V8MyiUQAcBAIsCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585682;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=BzXfA07JLOoTyhN7t9m0eR1ydaeI0ygvoWNH9907tIM=;
	b=oTAgTSeUPShygs3qVhAMaOG9XiXyjNXNZyQNI+XgmqQc1zgwIaKqVyk0beUOWR4RsW9r
	 CWu8+g/Wa8lGi8CmSjRdj3vHCdGmmNdbqXgMk7Y7QbxsHKngY85je/nIWn0/nF6QqEpaw
	 fuMXmVjy0NQeR19btsd3rj412fAY9Iqar6uA8y06KhI8xSGKkggUsmkR1+U80APaLcZSh
	 ttkEK+6U3ujj0hZcG7CmFTnVgodXt2qFh8evfz5j8kOzSC5V6jpX6W1Hq7wjdfi0kRafi
	 dPnRX0UQIqvfr3C/HORxG+IcTVlT+sY55dcefjlOvSZQUgmE+lTq4EUEBgc92eBhUGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRUqnCST;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF6A606A334
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRUqnCST
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 986B91F0093B;
	Sun,  6 Dec 2026 19:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585682;
	bh=BzXfA07JLOoTyhN7t9m0eR1ydaeI0ygvoWNH9907tIM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cRUqnCSTlCXs5iJ1NbKWQW/xUbC3T4QjgV4BFxEUMki/SoCW3pbYEqOJ2w0MnyCJy
	 8WPr1IFmubmhJU1DvbK3jsAssWZOLK3kZ90Za1hlsGci77RjyxaW4hGS7pnF2jKUfR
	 P+AeOpw+VroSsOUNGtbgbJs2p4nfkKZsspDd6wqPWgrjhaZsVc6grpEW0DKUpLjRx8
	 eBc5Oy9SAn/Ng9r/6QXgiveg5Mm4V56wv9esGiMfggtjReG53UpaYBueI5qoeH1SsF
	 52fdGDswEr7iI2Iyll4gXzpSFHha30+fcLxHZLCk1pmudqx3qSzKKQGL1G/cO+bV53
	 oXnPvFI2s1dGw==
Message-ID: <sashiko-outbox-252787@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 00/12] perf symbol: Add DSO/symbol shrinking and
 enable lazy symbol loading
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206190053.3584-1-irogers@google.com>
References: <20261206190053.3584-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:34:42 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 12-patch series:

- Patches 2 and 8: no issues found.
- Patch 1 ("perf symbol: Use dso__named_symbols() in dso__next_s..."): 1
  potential issue (1 Low)
- Patch 3 ("perf test lazy_load_symbols: Normalize vDSO temp pat..."): 1
  potential issue (1 Low)
- Patch 4 ("perf dso: Synchronize dso_cache access and make dso-..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 5 ("perf symbol: Add symbols__shrink() and symbols__try_..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 6 ("perf dso: Add dso__shrink() and dso__try_evict()"): 5
  potential issues (4 Medium, 1 Low)
- Patch 7 ("perf session: Add dsos, machine, and perf_session sh..."): 2
  potential issues (2 Low)
- Patch 9 ("perf session: Add dso__session() and session-scoped..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 10 ("perf session: Use session allocation wrappers in unl..."):
  1 potential issue (1 Medium)
- Patch 11 ("perf test symbols: Add session allocation wrapper an..."):
  3 potential issues (2 Medium, 1 Low)
- Patch 12 ("perf symbol: Enable lazy symbol loading by default"): 5
  potential issues (5 Medium)

Detailed reviews have been sent as separate replies to patches 1, 3-7,
and 9-12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206190053.3584=
-1-irogers@google.com
