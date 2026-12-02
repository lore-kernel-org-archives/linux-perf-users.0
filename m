Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200238;
	b=D2c0yNBQWTN5HANHNy+xzb0qWDI/tj3z6hUKBACVwvwNiVWSM8r6uboYNc9/OQKrKf9Y
	 EDKligGDQmc1ROxYF6oMDa4z+Bs3EfQ/vJmwMJFRGQYOzwfcNLzFo1W0T5E1LqshxXNSj
	 PSdVMmDhQMPGhjBY6OYjGH6OWdiL/HRSrMsmDASsZ/uYatoPPu+mcx5XqOORTZRsG1VGz
	 yruPiEGMysHcV7yQyAxLTzFoJlmu+eqBPJyaq6CPJtshI+mLNGktPULN1CVopMyoAJ+ND
	 G00xU75XkuT+L2o3z4EbATi3TbBrJv5rP7KcRrW02QZXStWDpMvSTJOE9grwDzgurOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200238;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=IA1OI+ii1Y1BnkzoFYhE7jsAg3laF2m4i41mlH+RGD8=;
	b=WTjwweYQFJ2a9UPP55m7dE10qfBqhUV0iUp7ubEsdl4UY2UkkaeLWrm5y6BrqyVdtMpq
	 mye725Qc9u4MgWJy5DTHWTEWH6wG97iZiQlamB+qI76VQMyBi5w99riHbboM01NIYaNt5
	 IJOFcghMUxD1YwX886LNiD74OPgvJyzZXUjJA2Dx7iA89FUA4WT7ahQDrZ9GQK59VhrGo
	 ehSHnmZh8Pd3Q707cuQ+EOX8VwrIjY8QBvZGP0LaH+raI8iFmElIeHqmPyC6I2zdV/2ec
	 3CO4qumzheghSnbzNbjjIEuAGZtmqA0SR7WCnaiKAWTkTMTdaj2e6+zrsnzsFcLVjHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7jqJ5gW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C76606A329
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7jqJ5gW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27FEB1F00893;
	Wed,  2 Dec 2026 08:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796200238;
	bh=IA1OI+ii1Y1BnkzoFYhE7jsAg3laF2m4i41mlH+RGD8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G7jqJ5gWpds0zRbyUT/66VJQPIBUafX/iYzLe3ONHsI/oua1cxGIX8Nx4bNyWNpPU
	 4gXXXM7OAGFhejC4tVR3xzs5/LwNOYPVlIEW2hYLPGdNcib5suqr5nRY1G1Jjyq5c3
	 6cPN6uxL2luBs4AOhizf8NATvGCcLbNjCXww0OwqspIRW9WVL7gVr8iggBFtXehyk8
	 VCMfclg4IIhCvzuCb44ido5CJHpfyE4VbwgCgFrPyr13OEaGNKJIq5jvnbBEnjnRM6
	 52eQsPIoSL4Nw9Z+xehKUPxV8gLH4c3JGq+bFRt/9u1vWq8tXhNq4qpRzNFW+iB9mX
	 YjrUP980UOkPw==
Message-ID: <sashiko-outbox-245196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 23/36] perf vendor events intel: Update jaketown events
 and TMA metrics to 5.32
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <10cf3355afbf3e6ac996e41e31afadedee2175e8.1796199085.git.irogers@google.com>
References: <cover.1796199085.git.irogers@google.com>
 <10cf3355afbf3e6ac996e41e31afadedee2175e8.1796199085.git.irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 08:30:37 +0000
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
- [Low] perf vendor events intel: Fixes tag cites 376d8b581b76 instead
  of e85af8a641ba
--

commit 36d30b3074df592faf67ab99fa0eb1d56df689b7
Author: Ian Rogers <irogers@google.com>

> perf vendor events intel: Update jaketown events and TMA metrics to 5.32
>
> The updated TMA 5.32 metrics (TMA_Metrics-full.csv v5.3-full / 5.320-full)
> were published in:
>
>   https://github.com/intel/perfmon/commit/3f0091830d5ec3c1cac94f8c576594a=
3efb5375f
>   https://github.com/intel/perfmon/commit/e4e1b41d06c3bf197bd8e60484b43e0=
2fbc20b67
>
> Re-generate jaketown events and metrics with create_perf_json.py:
>
> - Emit ExtSel on QPI events matching uncore_snbep.c event_ext.
> - Filter TMA Related metrics and Sample-with references to available
>   events/metrics.
> - Prune unused metric groups from metricgroups.json.
>
> Fixes: 376d8b581b76 ("perf vendor events: Update Intel jaketown")
> Signed-off-by: Ian Rogers <irogers@google.com>

[Severity: Low]
Commit 376d8b581b76 ("perf vendor events: Update Intel jaketown") originally
added the 48 QPI uncore events with ExtSel set to 1, and they were later
dropped by e85af8a641ba ("perf vendor events intel: Refresh jaketown metrics
and events").  Should the Fixes: tag reference that commit instead:

  Fixes: e85af8a641ba ("perf vendor events intel: Refresh jaketown metrics =
and events")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796199085.gi=
t.irogers@google.com?part=3D23
