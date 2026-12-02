Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200279;
	b=nUFV/X8bVOt0uKO2JszPQ0B9jHKLsy0zfwlzh3oQa6YAc55mG/UJJT7Qi4INVXWlfRBM
	 Q4/g3xwOBmNA0fE/p3JX7rP+nlSh6xmRo3B9xAZ48KBp9b9cgEPIwTPSoTdJnK/xn9QhC
	 63QhSBkDFxXoDT9kdXaAUc9HYLQDt/L+DeTp3saLXvSJQvmkPnxIWqRCKlfWbWpMOE8wF
	 dox0xG97CwoXNy3Wg68LJBI33WJOyw8DYrBfxzUi/m3UggVnIVaXt8vh70Of+T+JurXGp
	 QiLDR3j6283T1CJBqRpod1eZ4fVXk4j0SPXNut9b1UEmiMPc1WZYfWP3MTmXkBy6/8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200279;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9Hfvair35LDMGz3lhGBEmQFoA22YrfWX/v2TX94C1pE=;
	b=gQCpDBFlVil+hVB1JfZqpJBfAOlL3v2Dub+7m19izaOZLrEVoXFuC80v80mj9uW5vteW
	 /LuKPf4to5MEdK4vOpUXUNoPLQGlW9D1tQnKtEK42pkoqOXX+9hrL0mZXMC2+GRPqiZEC
	 YImL9hGT3tSTZk6F+y+DpAbFVNGfJZJRPG5ck+avkXsMqCrMHrUUNqYolpxl2zdlyH6+t
	 RmupLxsSrBV3iYf9QDqpSHdqUDLdKB5G/boTeFWITU1vNMcwXZJdRYfScYlSdHc2VjKcf
	 4evSUIfdoTqnMXX4sUOdYy7hzNd2Mb2NCKk54Tgos0zExXXI6o5FLGpZ93lzczR2Zeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVdECM0P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9585B606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVdECM0P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B03221F00893;
	Wed,  2 Dec 2026 08:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796200278;
	bh=9Hfvair35LDMGz3lhGBEmQFoA22YrfWX/v2TX94C1pE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BVdECM0PjqB2x+872lCGOMT8cbjwled1LroxPW4K4n0v3jMD5cJ/aCa+BML4VFbkW
	 assrO41o+LwQ34gKr1s811279uNqN8vRKuOcXUYotMulUtB2prX54Rwpovvvf9QB+h
	 xDDOcveXdqBmIFIGF+PTRhkZzmOs8o4U7vDdUT36S8GIcmgwoTi3WjQCWU5/PNijD7
	 VDvJWAGleByYDtsL+EpxqfeiNTWYM6jkCH3x4mAj51d6iEB8BusBep31+yBTu5L7ID
	 WVlV9OM1LK7/wdjm3HtUGg35w7RzTL0wL6/GC879Q3StjL6kDcHQ5MBsms8LKgYNjM
	 zu8j6sNLIgU2w==
Message-ID: <sashiko-outbox-245198@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 22/36] perf vendor events intel: Update ivytown events
 and TMA metrics to 5.32
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <668b53eec1641819d5902a483cd5217189249946.1796199085.git.irogers@google.com>
References: <cover.1796199085.git.irogers@google.com>
 <668b53eec1641819d5902a483cd5217189249946.1796199085.git.irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 08:31:18 +0000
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
- [Low] perf vendor events intel: inaccurate Fixes trailer for ivytown
  QPI ExtSel fix
--

commit 6af011358d2929d46f2e418a1b124e7f083a9ef3
Author: Ian Rogers <irogers@google.com>

> perf vendor events intel: Update ivytown events and TMA metrics to 5.32
>
> The updated TMA 5.32 metrics (TMA_Metrics-full.csv v5.3-full / 5.320-full)
> were published in:
>
>   https://github.com/intel/perfmon/commit/3f0091830d5ec3c1cac94f8c576594a=
3efb5375f
>   https://github.com/intel/perfmon/commit/e4e1b41d06c3bf197bd8e60484b43e0=
2fbc20b67
>
> Re-generate ivytown events and metrics with create_perf_json.py:
>
> - Emit ExtSel on QPI events matching uncore_snbep.c event_ext.
> - Filter TMA Related metrics and Sample-with references to available
>   events/metrics.
> - Prune unused metric groups from metricgroups.json.
>
> Fixes: 6220136831e3 ("perf vendor events: Update Intel ivytown")
> Signed-off-by: Ian Rogers <irogers@google.com>

[Severity: Low]
Commit 6220136831e3 ("perf vendor events: Update Intel ivytown") originally
added the ivytown QPI events with ExtSel set to 1, whereas commit
8ee37818a057 ("perf vendor events intel: Refresh ivytown metrics and
events") stripped ExtSel from those events and added the UNC_Q_MATCH_MASK
and UNC_Q_MESSAGE.* events without it.

Should the Fixes: tag reference 8ee37818a057 ("perf vendor events intel:
Refresh ivytown metrics and events") instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796199085.gi=
t.irogers@google.com?part=3D22
