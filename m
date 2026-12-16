Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458838;
	b=Vz86mkUnN6nabkcsjt63gL3sx32BAKB+eottqAp+m3ChTzKMqyLiUg7i+NNLMtly2xpT
	 ZhErS0ZNSVyQLMNeXn9JCqh249SqNqOhlTLoDoz+kOCXMaA4Mo/p/BrFvyDn5KBuptOhk
	 PY8EjH0Lr6j80YQ/T/F1yHYjbpTTSu9o8q6rEQF6d64NNoFkyLDAdOZpKxC6rk5+8NnA/
	 iI0sXEfM2FVrWxn3AYqNS41PJOnPzYrS6ODZe7n8EXWewaO5QItUneg5pfpr34Qmwbi1X
	 gnpCHtm2L+JELOyu+3nhzOFRQbJv/D5jhyapvDMrwqlyeFZKIY6daxMs6ZZJJt8JNcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458838;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oe+bkdhtupMpkmW7XXxhJ8ygvjoCxuRrRo3UUtzzF5Y=;
	b=wQxoeuS+iCnmOMwa9xTxUgpCYnzGBegELSEAPTGoODuR5qQhhO8l1vXJJrykPa1VyXOx
	 gOiWj0kGK5+zhyAORfU2nw2qSx4z7N+iMlGMkAU/HVSidV4KVmjUmDArQJKLh6qptWxQC
	 xTD1uKFuIAGo/nhp3j8VPZLOODPVw+UfWdgsPhk/qgdL3pEJpN50bI1SOIG5ZdpgNMVns
	 C0MmHFTZ7orToASVnKMdl8z2b0MLInJgmzY9hNGpastoaUSdRpVC4/zyEUTbW8VQ6vhkz
	 Ry1h2Y8cZ67jO1X8mx1gwvfPLGKsUmCXezpAIm9Og2qsnZn9XnJzkPw4dUAKad7UJXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvUWrlDv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D708606A6BD
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 22:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvUWrlDv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0B6B1F01567;
	Wed, 16 Dec 2026 22:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458838;
	bh=oe+bkdhtupMpkmW7XXxhJ8ygvjoCxuRrRo3UUtzzF5Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PvUWrlDvbTmRVu8E48ADD+fha7SvdjNJWFeP3JH0H5aST+hM2ssYnNoQNtwdXkHQp
	 iJX4HcNqsYkLZn9OGbcDOH6obcGfo6xddSrm11rQX3PFPEqkmRKgErRtHJ5rJwPKwp
	 OpfK7WkYrLZ1oToVwxW6lxCESxd+Tr8THlKKMtxHlTK7wox26jmwiiOpxL/jrM83yW
	 zla5j4mOTrs2yLJngV/1gTCmcGF1jjLio8aMznwUXT0VeX3VweNkOo7w9a5A903IYQ
	 wgpd/xAM2Cg5UuP4zz5Gi7+TncI9mqKfijuiUuc+rV+gnGNtLGF6UkUMbyV3k2rlMK
	 RATgWCSxpGmZg==
Message-ID: <sashiko-outbox-274087@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 00/29] perf dso: Per-binary-type DSO data cache for
 lazy symbols
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216210357.1287996-1-namhyung@kernel.org>
References: <20261216210357.1287996-1-namhyung@kernel.org>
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
Date: Wed, 16 Dec 2026 22:07:17 +0000

Sashiko has finished reviewing this 29-patch series:

- Patches 1-11, 13-18, 20-22, 24-26, 28, and 29: no issues found.
- Patch 12 ("perf dso: Maintain separate fd and cache per binary..."): 1
  potential issue (1 Low)
- Patch 19 ("perf test: Add tests for multiple binary types in DS..."):
  1 potential issue (1 Low)
- Patch 23 ("perf dso: Order dso__lock() before dso__data_open_lock"): 2
  potential issues (2 Medium)
- Patch 27 ("perf symbols: Use dso data cache in dso__load_symbol..."):
  4 potential issues (3 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 12, 19,
23, and 27.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216210357.1287=
996-1-namhyung@kernel.org
