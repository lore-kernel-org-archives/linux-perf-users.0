Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480699;
	b=sppR1KbX79QnEwPcWuUfOHkxqERqkOnYUss3RZP1dTlfMfCAr2Z1xb6tZh4FqsoWx2cg
	 C6hr9IxszmRuDsHi2yT6KoQudsV1DpTT4dUHe0GtJnJOJbhef+yRBG0oZ4GYU/NgLCb6m
	 YTx6kSoI+sKvNzMMbKU5ioEB5zOXqnRcd0ZJJmOCkLtB52mX1+UuTYksKYhm5eoOhKDgZ
	 Z5QyRThJ+cdnRSL2fvJkSM/mSUE7xY0E6iIIl236ZZhvqHdGxs+I9F+c0pTUTh/Q16KlC
	 eJE8DztVy+YOl9r4LkQZtouOr75fZNnUalnw92cYf1DP0X63AO1O/2D1Wfn2j5eRv4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480699;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xkl46L/+WYusnosoC2jNNkEk8gaLlHxn9Ssmm+lHZDk=;
	b=ngGMWC24OymO3Pc4eOldAlFvLUQY8FDXor8+UsdzbvLo4M3oTZUC9fPd0yWY30ypAD1U
	 wY5+cw9yiqssx5OGFIMvP2tEHZy1Bhz0lOEspSXAq4NgDykF/CuTiPg1rV7faSSNbs745
	 qE3covXhssQjdzc6KJyVZe0da1vo69hvjTHWJw8Rqc7clVYDF3PEBODTYJ/gVlIcOlda/
	 w11lOznDGS2Q0kNCIsuxH+4B84OW+aWtzzrDLMkk9UUVKIx94NOmNMjoaZMkQP1T/1711
	 zhXqQJrEAEuuU6gOj19VhEtv8SiOjNPl1PpvTc34yNWxH5EoUGjtCxJh7ybx0Z4VzBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHOOOdRw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD84E60A3822
	for <linux-perf-users@vger.kernel.org>; Sat,  5 Dec 2026 14:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHOOOdRw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 376461F01D46;
	Sat,  5 Dec 2026 14:24:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796480699;
	bh=xkl46L/+WYusnosoC2jNNkEk8gaLlHxn9Ssmm+lHZDk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HHOOOdRwev1fnn0Y+87SeEIXV1wLfJ0235kAWezVi762w/QOuxyd4+f8QSJg2QSmm
	 H/vDzS6Ct4Syu8np+/QkZ3m7DCgG5q68yPVwOCapyO7VxnPkDpq2oEuktVkTwploI6
	 IalqfwjZXaBuKj5dHliGxB0GPS2tz2FscHOvc00cyWaDqcyUVnIuKfsOhMlrZimWB6
	 UGR2F3pvT9BbA6FZvYufj4pS3qJqWH7HJtujZG3k10Vb8oZI0/LO5Ff2Y0rQ/JuiRc
	 8pfs0SKZKpat1WLrTzo+2kaZqSRotDGkq+6XUA8HvwwPoLEgWE/TVABUHgDo9Me7ml
	 Mqqh5woWM+qxw==
Message-ID: <sashiko-outbox-251626@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/8] perf/x86: Handle overflows of counters stopped
 by a throttle
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oancea Catalin" <john3@mailbox.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261205133221.3294-1-john3@mailbox.org>
References: <20261205133221.3294-1-john3@mailbox.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 14:24:58 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 8-patch series:

- Patches 2-5 and 7: no issues found.
- Patch 1 ("perf/core: Disable the PMU of the context in __perf_..."): 2
  potential issues (2 Medium)
- Patch 6 ("perf/core: Keep the throttle mark out of hwc->interr..."): 1
  potential issue (1 Low)
- Patch 8 ("perf/core: Stop an event which overflows while it is..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 1, 6, and
8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205133221.3294=
-1-john3@mailbox.org
