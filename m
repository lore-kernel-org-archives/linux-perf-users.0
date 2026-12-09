Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835939;
	b=Bgp4Q3HF/hCPo0SFZA+v7S2Dz98v2t0ZSQM7glsWS/URu1mUzHVY4QfJs+sOCCRJFVFf
	 CBInIJUWFojqVjNIbI6Z8OqGPd/V6N/4UNbbgkikNDjULW7ooQuS5vxF1O7XfAm8+/r8w
	 1G3b/HH5IL4YZmmv8LzZ1nrK1ALfjtxZ8nqK1Zx4lepblIg26wGbEgj/x/Bu737xKysdy
	 XykOMMGdFbIHGWS8gwjJyrbhzvyFh4uZEJNEN7qzvxpuZYwgniyAASUkZx9OUHo+ZDHuG
	 7XxzHOSbE1+HcoZIWm2e66zt+tExD837LP0I80eQT/RPqwOBQnbmoVE8jqgXPU//fSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AMqTfhHGsQJUDBXEweec9ghE39pUsopJBqEES97EvrM=;
	b=LZ5p0YI2iGgGMPnVSOkJBFK6A/o+UX6AhRmCpzU2D1jO/6jBaNjYqChwbw/PRtUOaYEh
	 rdZfljHQWVJCJ5oOVRLkHpgtqo1qAOJOdqDlHDSF1ZTxoHCtl2JuBSEtLVT5pVmrn793N
	 nNgbPb7B7tbiNIXnBNxigVp2JOvRq49UwNxt5S6Zr8w2Zm6ovBggS1auDYLCqEbAhjfJ8
	 V3NhxTA76XpmVVVLLJEA6IoiwCeMNQit3bAVgNY+y8a3w5sDCpaU7VVSMEBCrPJrhultt
	 IVvZRJzaDBfmJJnP0cicM3ssQIoTo9bM0uikCdelFhIuGs3vFPmqzdkxntVbKywQNPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buIFY6z3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB381606A338
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 17:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buIFY6z3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E91F1F0092B;
	Wed,  9 Dec 2026 17:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835939;
	bh=AMqTfhHGsQJUDBXEweec9ghE39pUsopJBqEES97EvrM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=buIFY6z3BJn7iUY05upTF0qsSPm68euKQ0IfZtuKxwkGgTRy4e5EKQoC2LFCrV7+l
	 7ezfSuxnDT7GO02nFHg5iHwkwkc6Yys6tqNliUrNiWfgpDDQBO8KbadMVt1/xxPicv
	 fiyiyM26Kjce8+jhtLzVYKDn8EeW63uT+Hthl83/OA4OM5i9m5y+pTxf480c1CRHZe
	 ky2xTFi707xT+RzFnrphuhUlcT9lC0LuhIcgHZnUdKX17mY6iZ2O72Jkk0t8gf1v+W
	 8PAH/eKprMTSy1HI00DO4ke26A13vdZGb7fvs9npqFbAvS6WXGDI0rs/bNYkrySIpT
	 M/ce1w6tKGcXw==
Message-ID: <sashiko-outbox-259235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/9] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
References: <20261209163830.476066-1-jthoughton@google.com>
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
Date: Wed, 09 Dec 2026 17:05:39 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1-5 and 7: no issues found.
- Patch 6 ("uaccess: Fail user nofault helpers quietly when curr..."): 1
  potential issue (1 Low)
- Patch 8 ("uaccess: Refuse and warn on more user accesses witho..."): 1
  potential issue (1 Low)
- Patch 9 ("uaccess: Move the NULL mm warning out of line"): 2 potential
  issues (2 Low)

Detailed reviews have been sent as separate replies to patches 6, 8, and
9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209163830.4760=
66-1-jthoughton@google.com
