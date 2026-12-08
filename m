Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767980;
	b=XSWWqiB6mWKGhYwT9dbYTY24Krb/3dhR0lxgPQuzwRUlp7QfneI+ER47x7ttvaCE6MKq
	 kxzZlMzXUf3ClxLEyglyoUY3/H79721KXg6UYu+RmmMmw5Zl/Q1WTVUl7ZObtFVHyoM4h
	 MoGTzK33U8hLa4CCoMr5YAos1U0da1zWf+h86yXrlOY8uerD+tyiKgktfzhDBzFw3P/Tm
	 aEoMgMiJewLAICshXFAy26kNugo1eWKPYdzCA+9xSUWjMiPG4iee44UvZgSrT4nfuGwmB
	 L7L3rD/+z7/uHe8T7+cngBDQtPhvqD0Ugh/wFFo/97O7k95Clz20y7up42egwlaezkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767980;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o4CsUjaQ6cGwVuVW7wb50ikE9cmq52nhi66nq9bSIts=;
	b=PUyVaxC7arvWEVXerJ03dxqNBd6oOriakpnwm9KP95e5TIYfUEMp7ZWFSqURBq6u3uTU
	 dDx9GeMnEocVeiTnSiRB3B2sWjI+vBVJxZBMsgslbWyDjVLtAdpWcWdhoKTRYb73KZ/Ie
	 H+BuW7ttNQFtsp+7NOMyqQRvndTuiP+GloQqX3Hujw1fKghVX4QW4Asz/e00xmIwYcVZX
	 thOIr0OjAZEk06wcguBR34E+XWAqImdjOx7d5hQd5QGDmXQ4I8MS0+tN7uy90EHnKrBrN
	 sw72uolmKdgFQzgEbg0ZzPJC0tkVpw9IIBC8Dd+E3vx7+F0CYtRvK1Rwn+DkWCaBQpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OA7Ig/gN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CAF7606A32D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 22:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OA7Ig/gN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C35331F0092B;
	Tue,  8 Dec 2026 22:12:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767979;
	bh=o4CsUjaQ6cGwVuVW7wb50ikE9cmq52nhi66nq9bSIts=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OA7Ig/gN+N5493HhcDlpZMmybEtiWR0c8lZJ5HnJUXft3sSko3gNqH8jrU374ogb4
	 zaWZCS6yCbqXxZdvjregusZO0mrpjLoOUvotNju2aQJI4dKTGHVTmqRJy4r2hTD4nv
	 IkjX/jkA6nNZ7BW3Mg6cwMmrGkgvqGgo1RIQIUuj5JO0zobcGlupL/aG0yUcUicrgi
	 FbzI8LkBffTcNw6+526M6IoOVBU3dIgaWKNSg8oG6PQXKJHKTB7RGUvEVe2/Usumof
	 V9LrgmX2LhVlax+pBnh0+28p5Pd4eYPorgoZv8bhq4G1Qz43JvGvbbChHrL5zC+K/d
	 OyEwYfe3iR/5w==
Message-ID: <sashiko-outbox-257600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 00/16] perf: Per-env PMUs, cross-arch CPUID matching,
 and perf_pmu_event cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208215047.2349040-1-irogers@google.com>
References: <20261208215047.2349040-1-irogers@google.com>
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
Date: Tue, 08 Dec 2026 22:12:59 +0000

Sashiko has finished reviewing this 16-patch series:

- Patches 1-4, 6, 7, 9, and 11-16: no issues found.
- Patch 5 ("perf pmus: Introduce struct perf_pmus and perf_env__..."): 1
  potential issue (1 Medium)
- Patch 8 ("perf metricgroup: Pass struct perf_pmus to metricgro..."): 2
  potential issues (2 Medium)
- Patch 10 ("perf pmu-events: Add e_machine to struct pmu_events_map"):
  2 potential issues (2 Low)

Detailed reviews have been sent as separate replies to patches 5, 8, and
10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208215047.2349=
040-1-irogers@google.com
