Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380705;
	b=XamhYpBlvovkevBEkzu5RGrB5rSZHl28BN7hw9WbS/A7MukMzpV0raU/tlvPYUYCZ9xC
	 AX4+n0qkLlyPR1ay1KQhtSquiJj+vKDBIUVYzUB3YnMELsTpCdKg/Nxzsmpnuv0dEsMDo
	 Kj/xmHG1OhS2kWFjBDM2IEJ7o1uVQIzqeAPQCa+JQu1ktlYvzw64JH22ODTvXUf+czeUn
	 lwRjzUOnDBuqbZ8bfENlY4JPN6vUTn0Szuy7TAgpRRX/KHI42smJE6+hOdhuaL0cDxny2
	 wxCbYgJxxhDFZZ+h1iKo3E+Ao4DT5hN/gIXDH2rKN8/hMkBhAe2n9Mu29XsTjZUDXWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uyv5L8Ok7nTqawGuZmVnaAq1SLJ3kYnpYJkN+3++jAk=;
	b=VQmsrHihl3WbTusDF0sVl+/Cdw9LLUmT1QvxRmG18BrFEakwZqL4WJMNhub6qBTGoZlw
	 pdQ4qH+xUuyjNsRq5l7A2o44QQFiS/QrV3tMUKQtU4jiLNq/u7WvQhjowrWmNznPx5MtP
	 kdw7+MHTrkQQ3w9HCbqAfxs7aFdS1SnCahWe7SNy2eHQ4CCBR2bFksyquB2t5tU7B3g/6
	 OO9OfV3uS3yUkHn/abJNxgr3aeEswZPh2oix5xZdBivcj1lrWqOZ2Wq35Zkv9rSNgQYaJ
	 ffGJuAlWEYOgTjpE82D1gFkI3XZcZjaBEV0eRvl24MDUS7zabQLLZeOSzLEyZ2Qqepg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nXPYMp27;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB1F606A324
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 00:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nXPYMp27
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A5AC1F01562;
	Wed, 16 Dec 2026 00:25:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380705;
	bh=uyv5L8Ok7nTqawGuZmVnaAq1SLJ3kYnpYJkN+3++jAk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nXPYMp27G5iVLNNOpWYaC8OfchUUdv5yS7g8zdjvAb/UdqbVPbfjY9I7Of4vrQllg
	 Gg9n7fX7USc0XgjtewDCj3PtQ6TsfZdXrNTPGuGdVxvneC8mmOyW0ONr+GrwwkTm52
	 JvFO5nHJVJiDPkgk7mQPGtaCmdgPL5e6nMWEPhfaCDmKVp7ZPDoL8ZhBsDoWwT/Uzh
	 tl76ri/DeQuR/L+Gnu6FDgH9baZLOwn1cinDD/49GiHvCfapcPS91eyZ8bPRuu9Wt2
	 vXJO6/NWvv8j67maHDfw2gsYSTk2+7ExzaT4RqDILjs5LzIQrUixZM3BcbCGKNL75y
	 Feu8ApYNSXuhg==
Message-ID: <sashiko-outbox-271699@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/6] perf annotate: Data type resolution  fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216001035.571700-1-acme@kernel.org>
References: <20261216001035.571700-1-acme@kernel.org>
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
Date: Wed, 16 Dec 2026 00:25:04 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 2-5: no issues found.
- Patch 1 ("perf annotate-data: Split three operand x86 instruct..."): 1
  potential issue (1 Low)
- Patch 6 ("perf test: Skip the data symbol test when recording..."): 3
  potential issues (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216001035.5717=
00-1-acme@kernel.org
