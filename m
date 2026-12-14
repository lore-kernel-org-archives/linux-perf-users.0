Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274488;
	b=ZIqSbRgbsQwVjT97qIwmNAehuKTtU3fo7I/kx2KLZ7w4gvzRJA6re9DSmjr81QaltTke
	 U737uXpu2mXpHPwPXRbVb0DdcArOa7sIWKVQbQ0H2ru/m8vWbBeG5EH1wLZmnD505moXp
	 7ioUHKmOXO7CL9/nq6T/FgtDj6n9/VMv/7zKjhjhK/j0kggUWQy6ldeZZbPCkzEqTShFB
	 ph0lnN7IPt1Dll1/qX24HXGJK6wl+Uc2B9Q9KSvS9G6NJaj6a3/Qd+FaAYsjfZM3S0BHV
	 ozv3b+O6Ch746ozE3IvdTTNZNEs+ZKnWWZEPJIe0/s1GuU1/mxsfccSSeyz4ktVMSxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274488;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v9gvA60L3TGDGnEw5LKKdJ5+qYFS5Cw8TTu6Uduw38E=;
	b=39N1Q/i/8vIJlfcLpsUdKpJcGdLfT/4BCgLgPKmWW1e9WXLbeyy2zGP4eG1wDiMwrBel
	 N+wpPNiwpQXnivqEJNysMebHtOyDqSscJWJW587xyqJSywqLqiaNi2phTChG3nlNwGC91
	 geZp4aXWIt8ODec7sITOAD522cMo2XEcAtU+c8ghmwNgEZueRrI08LIv4+Tvrrl6y+U6x
	 leB+lTRHlsswjYrgN1krhgse3VMETzoOXCDt0jONrfk7a1clj3D51DqBa0VhTzuYzZdX9
	 Q1vv/OWighNSriNw8Q8b4nRrA/BaEiwV2wW6TPG3eci5So0vCGspRi1GRAj8TAlM/hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zjp680kQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB2D606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zjp680kQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66EC41F01564;
	Mon, 14 Dec 2026 18:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274488;
	bh=v9gvA60L3TGDGnEw5LKKdJ5+qYFS5Cw8TTu6Uduw38E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zjp680kQYeocZQWIqYKFLHmQ2RblVIEeS+VnR0ZJwba39EA8pePj7mpa1+jcfNUAP
	 j4H5cTFpqtCI0qS1eLs0lk7DFGeBgbcAa9ZxlCt6APldQd2/oaTFF4oXYvw4H/1zeV
	 nsgjRinxbvehQ/hhwHuiA3QN41sz36AezGkPl6tqRY6m1pSu24lehBhRC+2F9AEmUJ
	 rVzvdE7un8iMRtyAdw7AqnUbA+z7IOveKhBi+SBEPmtzFE5uWfrmtBxovv8Mymyhgf
	 xYqH2itmpySYoFtKWtLRrIiHnU1QRDupz1VdAaXRGToazOyPJirXetOr9IvTXcRH0p
	 MJnwShmir2hAA==
Message-ID: <sashiko-outbox-269312@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 00/15] perf symbol: Add DSO/symbol shrinking and
 lazy-loading improvements
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214182919.602130-1-irogers@google.com>
References: <20261214182919.602130-1-irogers@google.com>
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
Date: Mon, 14 Dec 2026 18:54:48 +0000

Sashiko has finished reviewing this 15-patch series:

- Patches 1-5 and 12: no issues found.
- Patch 6 ("perf symbol: Add symbols__shrink() and symbols__try_..."): 1
  potential issue (1 Low)
- Patch 7 ("perf dso: Add dso__shrink() and dso__try_evict()"): 7
  potential issues (3 Medium, 4 Low)
- Patch 8 ("perf session: Add dsos, machine, and perf_session sh..."): 6
  potential issues (1 Medium, 5 Low)
- Patch 9 ("perf test symbols: Add symbol and DSO shrinking tests"): 1
  potential issue (1 Low)
- Patch 10 ("perf session: Add dso__session() and session-scoped..."): 4
  potential issues (1 Medium, 3 Low)
- Patch 11 ("perf session: Use session allocation wrappers in unl..."):
  4 potential issues (2 Medium, 2 Low)
- Patch 13 ("perf symbol: Cache and validate symtab file when loa..."):
  3 potential issues (2 Medium, 1 Low)
- Patch 14 ("perf symbol: Avoid per-symbol pread() for bulk and a..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 15 ("perf config: Add core.lazy-load-symbols config and C..."):
  1 potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 6-11 and
13-15.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182919.6021=
30-1-irogers@google.com
