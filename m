Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316107;
	b=TWgbFeLh1c64NQ7qKIE1mBYiN8zPfLgjiyIDHXifUKOy/thp4Q2SRYHVle76QbPz2+gE
	 lXbo2XmhQBeQGDC2QvlDlRCTXZgvmUnKVGnUujk8y9nr0VVUNaDu35A4oQC4+T36ue0XS
	 TDN5lqS7YwxOdeQE60DxztKIR587Mge2kPvZMb/2eGIVTRfxzxXLl9BwqrZLqxiFtcDDI
	 3ObQj8hJvy0UDjvwOt8qMUsQAffQReej1hKmJfERPOxkAI8wy9cQV6R4xovPl7B0auTVz
	 rgCoWk8s4ESjrsp+LSyJYSCArd78/MLIIF+uFTO0/KxtoBT39qXWmJ1bh5lKpz6m0MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316107;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MsHgeRZzd0UZg5SnP0DGIwO9QFz7cRDfVRVZn3gsawQ=;
	b=fgCG33XsziOVO/0DR98JqzrUsKyO8llKGlYQLbtGhGkHUUl9BURsUYjeKcIHRXxZxwHo
	 fxZx2TADhQxPdgLec7fMjsYqCrC17TWr4a2Pp53B58VdEIik3euer8qEkwjAhg4KeDRck
	 VLWAWzLs1j1vZNFE9PGE4sthSWrWg8v48dGHsYKUdF8xPyCX+MwS9hszyp9Id0+1nZlw7
	 yU+TtMkIO1yUwasxMLMxT7BXa67VjXgkivQvAdkiDM2n68NJ8uGTrQHuyu368pzhqt3a0
	 0+MGdzaHy85XltQ2yirmEx5a2+tHUZnDsZ4bZqz5ZxCESTdjPie0zsGOHeN3W1y2hMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxpB0ic3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C97D606A321
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxpB0ic3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47A9D1F01564;
	Tue, 15 Dec 2026 06:28:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316107;
	bh=MsHgeRZzd0UZg5SnP0DGIwO9QFz7cRDfVRVZn3gsawQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jxpB0ic3uNcXqLsW+p+BY20G2pap4O6yX3Ri9XxOw5YllFIb9JfUC+Y8/3xZIPE4D
	 7KXsyCu5sEimcJDAADXBJ1XVErKvkyinQTYIgKIrAzL0jb0bpQ1i5VbdZDMR+PKio6
	 ToQeWkKEhKvt5svC4nS87aqUC6E7QtcumiilFeV6kSAlSdNVsTp7HP1i44A4LQWEzr
	 KMm/rQWlSIH11LnpUnePkNCYKONrgz8gbWTdjoQGSEn2Mw77sWdsZpVscVdSMRigei
	 8X1nNNcVCEycARe/hO5Zn5eGyEswBBxSdO1F2Pls1F+I9+qktX8hGYAPJfAQXsQZZ6
	 1bUjKjOErgaXg==
Message-ID: <sashiko-outbox-270055@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/10] perf vendor events intel: Event updates and
 Diamond Rapids metrics
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <cover.1797314884.git.irogers@google.com>
References: <cover.1797314884.git.irogers@google.com>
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
Date: Tue, 15 Dec 2026 06:28:26 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 1, 2, 6, and 8-10: no issues found.
- Patch 3 ("perf vendor events intel: Update arrowlake events fr..."): 1
  potential issue (1 Low)
- Patch 4 ("perf vendor events intel: Update clearwaterforest ev..."): 1
  potential issue (1 Low)
- Patch 5 ("perf vendor events intel: Update diamondrapids event..."): 1
  potential issue (1 Medium)
- Patch 7 ("perf vendor events intel: Update meteorlake events f..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 3-5 and
7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797314884.gi=
t.irogers@google.com
