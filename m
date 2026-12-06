Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585627;
	b=ckTf347VskZBs4kVSm8vqHf1Ci2HOzeGZgSM8/BspQkryE9DO364e3Wzmxu/84w4Cn1H
	 81selu76JESvYez0xwpqihJtc7JBsrdHoCqMUCvmJEXyr0nrXPLQ+nXzGIaU8PGrVbucz
	 eUsVd16L6Q49e86F433Ha1OaGpVpNOPA+5e1tECDRn5RcVWZcoISq4SWfbD5LZyQgdVtB
	 nmdLe98E1NXzzSaICnGAYOtj4lIAPozHcqG4n8ZmcbuR11UerhI7i0YUIKor+8DSQLmQF
	 o1WKU9qyWT93V4UtVhqPBRpMYHtSk+YLydK92j1PNgEHFhN4czmj9xZt41j9t/hARtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585627;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nkegLn9MmEUlbVT0dg4NDUZWfCp7aTQNCLshAwy/iWk=;
	b=j7p/f80es2Q3VGPFvx1T149OkOTq22Ed+U269ukhnXY4ZgnZbZoAoiYEuCUG/IzTxja2
	 2SIG6Ns+rZ1WgolXi2O+JH6ltUuGViQYwlpS3gaArrOsJTjqCM+czm9SOyMnOfL5SR9PD
	 Xf1trYQNNo6fB1ehOFyWLfe+3EXNTIdBnv7tY4xwYIgomjxXDMYJ3lAUMizhC20IJCS3Y
	 do/aNhDVJRQuA9gD5y8GW7i+Zz84ZbsDNa+s8Unej1/jbtRwSyY8y1JoegPrr9BirlKi2
	 Fsv6fenW5P0Bz8e+dSAn/0WPZAJnULkeQa5mDuT5CdZy59ycDAYBty+wMlV3v9XtBoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Mq/jitD9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C20606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mq/jitD9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EC3E1F0092B;
	Sun,  6 Dec 2026 19:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585626;
	bh=nkegLn9MmEUlbVT0dg4NDUZWfCp7aTQNCLshAwy/iWk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mq/jitD9KiKujO2XLwx2XKZF2YZ2maAHeM3MnxJSDx3izaOQpQbJjQYYEVSGjP6gj
	 VlwY++giisb9LnRq/i0ml+yitxDF2OGT8Bz5PUya/EMWIQZfvW6tWmOTKM8yAiGaZz
	 MlLmB6ojdEKJW7TRdYGaQcXLOAxooIGJpRc+GAPsEOoam1dBNMit7ZrINXT0PWyOZq
	 SgZI8EtYcsftYMVd5kNHWh3n+B+o69YoBYlsLg747xah3zWZfsU7pT0suDJ9JVtUIi
	 EEMZtn1D0D4WXPCkoSqAF7TgQG/byVFAIfLurMHgvf6WBFqJrHMLUoG+WHRFxxy8CC
	 bpjdUptiaYikA==
Message-ID: <sashiko-outbox-252783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 10/12] perf session: Use session allocation wrappers
 in unlocked paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206190053.3584-11-irogers@google.com>
References: <20261206190053.3584-1-irogers@google.com>
 <20261206190053.3584-11-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:33:46 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf: unsynchronized thread__maps() access in
  hist_entry__session()
--

commit 82be16789834f54cf490a8db358dac81311339b1
Author: Ian Rogers <irogers@google.com>

perf session: Use session allocation wrappers in unlocked paths

This commit wires perf_session__shrink() and the session allocation
wrappers into unlocked allocation paths in dso_cache__populate(),
dsos__findnew_id(), hist_entry__new()/hist_entry__init(), and
machine__findnew_thread().

> diff --git a/tools/perf/util/hist.c b/tools/perf/util/hist.c
> index 3b5d4e13a96bd..ad5744d18b851 100644
> --- a/tools/perf/util/hist.c
> +++ b/tools/perf/util/hist.c

[ ... ]

> @@ -524,16 +526,45 @@ struct hist_entry *hists__get_entry(struct hists *h=
ists, int idx)
>   * histogram, sorted on item, collects periods
>   */
> =20
> +static struct perf_session *hist_entry__session(const struct hist_entry =
*he)
> +{
> +	struct maps *maps;
> +
> +	if (!he)
> +		return NULL;
> +
> +	if (he->ms.map) {
> +		struct dso *dso =3D map__dso(he->ms.map);
> +		struct perf_session *session =3D dso__session(dso);
> +
> +		if (session)
> +			return session;
> +	}
> +
> +	maps =3D he->thread ? thread__maps(he->thread) : NULL;
> +	if (maps) {
> +		struct machine *machine =3D maps__machine(maps);
> +		struct perf_session *session =3D machine__session(machine);
> +
> +		if (session)
> +			return session;
> +	}
> +
> +	return NULL;
> +}

[Severity: Medium]
Can thread__maps(he->thread) here race with machine__update_thread_pid()
and cause a use-after-free of the struct maps?

In perf top, display_thread runs concurrently with process_thread.  Under
--hierarchy, perf_top__resort_hists() -> hists__collapse_resort() reaches
hist_entry__new() -> hist_entry__init() -> hist_entry__session() without
holding any lock that serializes th->maps updates.

When he->ms.map is NULL on an unresolved sample, hist_entry__session()
reads thread__maps(he->thread) and calls maps__machine(maps) without a
reference on maps (hist_entry pins he->thread, not th->maps).

On a system-wide perf top run, an exiting autoreaped group leader can
emit a sample with pid =3D -1, tid =3D -1 after __unhash_process() detaches
its pids, creating a thread with tid =3D -1 and a private th->maps.

A later sample from an exiting non-leader thread emits pid =3D P, tid =3D -=
1.
In process_thread, machine__findnew_thread() finds that thread and calls
machine__update_thread_pid(), which frees the old th->maps via
maps__put() before thread__set_maps() replaces it:

display_thread                      process_thread
perf_top__resort_hists()
  ...
  hist_entry__session()
    maps =3D thread__maps(th)
                                    machine__findnew_thread(m, P, -1)
                                      machine__update_thread_pid()
                                        maps__put(thread__maps(th))
                                          maps__delete(maps)
    maps__machine(maps)  <-- use-after-free
                                        thread__set_maps(th, ...)

Dereferencing the freed struct maps in maps__machine() can crash perf top
or read a corrupted machine pointer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206190053.3584=
-1-irogers@google.com?part=3D10
