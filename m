Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405705;
	b=bkxiMLOL86Cp5gQd7OZdHD7dd8X0My+hVMrcH6b1+GA211bB8gUiE03U+yI7rKnPV7dq
	 rM1v6f/2aQRGjUY0b5rzuHLjfKfkc8msDBGkbI4pWwZ9AwPBMZksQcyh0ZWDkHVcpcEga
	 5zdnCr8wbtciyKkRhBUVQZvmAsHkOmz0xlWIMtzb8OvKn8Ur+QWabxIcnNYD9Q/LTzheE
	 Ic0eSr6sETeyH6eOQVdnctWgH0MQQ7TtSMo4Hy1qzOFaqXl1qFhrvZC29ucYwXxprvllV
	 qjQ4/gqGtbCvML5dMX7i3pKMFXmbvYfRxhAJSNfD9XPdsnok6RbUFDr/hyeWmyS7lBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SL7Sf1SWGWWn+jGPc09hx6t/PWgnwWvHXdPhiImwdBQ=;
	b=XGkO68imPoLiz843zJgFOk4ygDsFHYQaTIaYRR6OraHryhLmWZALTwGRnNVVMx1xp+A3
	 eUnqv+HtQjxOWWkQmp1nKDFZ/nTQ9SXGXOTVzxxN0y2K8onwkCsiQrtm04SVf01BERc7Y
	 euVFSmp7vIUr0HOQ79wbzMCzUSqOvDBV/2jYvcoRRsDfCgburhlTcI29nYGTBx3Ff05+D
	 ekTM4ziO+8LwKbiEwNYFbmNXHc/D9kVReDs9wWG20HS/XKA64GPzDpEeVSEBgH80mzf+O
	 Py8Clp+tajbYIfrJe6EhI9bsKBJnNNgeYuNDodhdgShRwxjEPpjZRmTVpzKqRUmNK9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjAHrRzx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D528D606A32D
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 17:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjAHrRzx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E3B11F00A07;
	Fri,  4 Dec 2026 17:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796405705;
	bh=SL7Sf1SWGWWn+jGPc09hx6t/PWgnwWvHXdPhiImwdBQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZjAHrRzxiQ4qGxOK6brUweki5SU1IIDHrf13k0hA4OEwnHDcr8A8vYiecLv86stjf
	 kvlbi8Bzr3t5Ozo8WWMBvAkt18dteVoF/awtccefUgJUFstc9i4WZy8VKf3iZMiokf
	 39KMGRmBkLZYa43kP5/j3dzmEpycf+Mpd0PJtqSJ2X8ZIT+sqGE8tLucQBARrE+lhU
	 1iJ2Z+V3Qz1webGFk67wxR7yUq4Tnb6l+HcZ63eSj/CvqPAFhtvheUzcwbelT9IJge
	 mZIRtqbut9THBdjIop5VucXLot+QFvFrWKpowi/WS/T/uyk27oPh8ooxE94Qbl+Zbu
	 6OXwD7V6e2Yiw==
Message-ID: <sashiko-outbox-250326@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/5] perf python: Honor more perf script options
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Remus" <jremus@linux.ibm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261204162426.4171717-7-jremus@linux.ibm.com>
References: <20261204162426.4171717-7-jremus@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 17:35:05 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 5-patch series:

- Patch 4: no issues found.
- Patch 1 ("perf python: Support inlined frames in callchains"): 3
  potential issues (1 Medium, 2 Low)
- Patch 2 ("perf python: Export inlined symbol flag in DB export..."): 1
  potential issue (1 Low)
- Patch 3 ("perf python: Honor perf script --show-kernel-path"): 2
  potential issues (2 Low)
- Patch 5 ("perf python: Honor perf script --max-stack"): 1 potential
  issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1-3 and
5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204162426.4171=
717-7-jremus@linux.ibm.com
