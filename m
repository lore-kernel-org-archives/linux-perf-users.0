Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641076;
	b=rKvqCHoKIT71X2kLIJM2eQ3H7cp0PZSy0ASJT+duI0uJWXGO++1WuBSX/SmAK1fmyhP3
	 XeL9Fd0RO/vl87QGdf8gpNzeo61j4Y7L9Ji8bmGFXuaclzcMDsBhcfTU2DuE03nY7Wo+F
	 wD1Yw+S+wGpUA9WBVLjkQQGmtGG+nt8dy5DPgpeLTGOEIJkvXaK6Bxp1ftB52nMuykdA4
	 QwdyQ82kSFkIvcF9/obRTT/JIPQmV4Ak8qjRihgi6/tG6ZxLUGXHGWDCGYX/ep4i2DocS
	 5+9LkbP296tuyRgKfLr6+gNOE95DXpOyxYKopFkPYrURdzhrwIzHI1eSDMSROAlWw4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641076;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CFOd8EqXOQQrxRnpfIlE37DfmK8QVbxJLzQWRxfRSAo=;
	b=NorLwWBlBa/+iw8ahoyqlqLDmJ2fccZf3cyodjfiztm2kbwvO0L6VQhBVyIp9jOemseI
	 WuSyc2dODrm4l8XT6ajOa3DFBDXOt/2QN9YBFgccOn+DXu9fJt6A2FhwsgJ5NitDyDyp0
	 tNgyKaBKLsSkoFaQHlvwPyldPaHRfbsXupmFvdhD+Nu/TIyzNLhpaSQcA/FsgceZE3MqP
	 KnrvWnEumIbfGX11tFP3ETeVQtlrkSEY9srD5+D+3bZRvce9F4D4ekPtRbYd+69jg9FvY
	 /ZtrmEX7oLo5plVz40zDeMsbtpPio4U1VyGmexMM3fGwqHXLlpKi7zfCwjSZSOe+vTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQQUxHKK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F35606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 14:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQQUxHKK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E20651F000D9;
	Wed, 30 Dec 2026 14:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798641076;
	bh=CFOd8EqXOQQrxRnpfIlE37DfmK8QVbxJLzQWRxfRSAo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cQQUxHKKirBz7kwgi1KnyGftZwfvsqS/ziC1phRv1gv56p9TuvvsH6n5aX9OzPALL
	 s3D6FS5SOrCuhpzgLyFDih8zJYB4Y8HgPk0b4o/mSm3NxJlNp73vuzZryCbeSYlKC1
	 +KhmJGfl0II6B6BIQJpc2CajhiFWVLytjoYEywMxrAnJn2eYxoNBoFIKHSYRdD2JRc
	 SY6vyTpEuIa8eQGoGzqS0X5EMvS2wVz6JTvl0aZROX0/fKqY0y98W0Z0C60cpk0cf3
	 S65PXBLXCwhjfeAh6Hq3KTCAJk36p23X7j3fdjj49BZAzq4e2YVzZFMN/c79DIfySj
	 VOC84ItoTauBw==
Message-ID: <sashiko-outbox-292933@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] perf/x86: Build branch stack snapshots only with
 BPF_SYSCALL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Menzel" <pmenzel@molgen.mpg.de>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261230141517.549384-1-pmenzel@molgen.mpg.de>
References: <20261230141517.549384-1-pmenzel@molgen.mpg.de>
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
Date: Wed, 30 Dec 2026 14:31:15 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 2, and 4: no issues found.
- Patch 3 ("perf/x86: Build extended register sampling only with..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230141517.5493=
84-1-pmenzel@molgen.mpg.de
