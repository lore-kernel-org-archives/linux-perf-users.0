Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743009;
	b=EgGokXLxpp6TxTXmRhwUKtU0ENvaqsZDprmMzW5lpTz3DJJKTPztK3CUwz2TW4t2nXJ8
	 oUd3yOwEjHdOcUF2OQxz6QaOXOGy44XEZvzjK3Xc/bPtf8XKqI1P0Ku9AoSMqI9w9HMsR
	 Wx3Oehgw/mZVFkxwFM2uh73pL/UyFEsSs7YFLS+zdy0/GTniBiBPRDPk2MZReKzC7KKLk
	 SBBpGpxjOeZ7ENC1xqxKaCIvLtXvOpa4HfgevyNFB8OlMDaEcnO4OOZi+mLaUo2kzMdpP
	 uyyPKpFcLVrzeYpLJ6CiE2eXLclMma0fYT/UGeCiAxzZBWvqsnwRaYNn1mRJjHHqFxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743009;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bbK3WYcnbw4eGtBNm3D+zZ7Vd2CVuToTbOqFFJPoc48=;
	b=LPU8r6LOYd3Qe3le4jghkmGonlHUo6NIqezbYXp/BxdYpsYzNZWAmy0TZXRB+wTbR+Bq
	 2Ry+k+gTZy90bFbhTVZR1CH30thXZotsguaTQ5iJ68Dih4uK5GoxKUxYNkp4RiAiq9GpY
	 5Hb2YmDL7GyCZYJSYD3Yi2iaFLpGBADsUpM6YBQR8g76G1wHiJk4cViYQd4At/FYu7Pwh
	 nfmaw1/17CpWX+cHU+2RDftuOjs7dLhKqHWMwgMB8P9sk9pkFRbyjE58cd4A3XoAQKgjT
	 pmxSncBeo4ImRPuF1pAAK1hFufTirjxpWNtJYz8N2dv1Ca/sZVtArGoiiQ85m3WFEMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lc9Jlz6S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874A4606A333
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 15:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lc9Jlz6S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 272DD1F0092B;
	Tue,  8 Dec 2026 15:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743009;
	bh=bbK3WYcnbw4eGtBNm3D+zZ7Vd2CVuToTbOqFFJPoc48=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lc9Jlz6S20N8AgfA3dQ6n8tM4d210NeIrzBLyG0igIHTFLkJY2qsjQntCorBoBiQe
	 /TxWa6P7I5QMtoaxSU37FpZ45vrBXJrb0n0sW8O0ZunaOcpBAYODk3ypfFskRsAU1p
	 XhmO8MxirLTmnXdry2nH9B8+N/61DZpBeibDQ75dk05Y+mOKe1M/A5rCWcN3XQ4KUu
	 TCAqd2IXcvNulRS0CaQMcHsEP6ClW1cAxGGItHJUgM8WwbmMvYeiKlFpnvO1Tob6lp
	 nFFiHJTz7IMx7Wd+2ICMpXq2Xe896fcG+oMzP4p7ZbI4OSPzEi2d6GeD4wc0kBfubO
	 fk9md7J5GbpzQ==
Message-ID: <sashiko-outbox-256865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/5] perf python: Honor more perf script options
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Remus" <jremus@linux.ibm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208145953.3851265-7-jremus@linux.ibm.com>
References: <20261208145953.3851265-7-jremus@linux.ibm.com>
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
Date: Tue, 08 Dec 2026 15:16:48 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("perf python: Honor perf script --max-stack"): 2 potential
  issues (2 Medium)
- Patch 4 ("perf python: Honor perf script --show-kernel-path"): 2
  potential issues (2 Low)
- Patch 5 ("perf python: Honor perf script --demangle and --dema..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1, 4, and
5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208145953.3851=
265-7-jremus@linux.ibm.com
