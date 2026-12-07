Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666399;
	b=3lrAigPfB0qw6XHelh1NQLmG61CdeT3LE3uioRZWZ813uY5LHpAXxxSd/NndAPORiugX
	 4PmmKVkBPrPgbmnZoqbLZe2xZ77suBSSsUdvu0rWTOUj3vK+7gBFKGp2MFuUSyUFIMn2i
	 b8A70akyEeeKI3xRLrWqk4M0W0iw2SXNwg/Nn10CXBznmeYH7sxYL1JGvint9uh6ACrls
	 JA3poCqxomOQntDVsRLZvFBJ0ntwVFQnfecVkjfzAsqyZfl0tg/Nv7vlYtDtc8cuv4WpR
	 ML0NABNSNeMZlXOWD92yxBOOW/xUaqUJOa43DFntfShLkwS8hnxS9Ha7XZpwzbisd6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666399;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Z6dkbGz77yONTQQ96Sf/P9po/yzOj714tpHbX1SyWpY=;
	b=3pvE4fWvL0G8rTdzcRoX6dJT7yDC8XNwjcWBvAUJC/zLSx4LqkgHh8j1x317Ftu+mQG8
	 8I/E1GxbFlbBJE4ENN6pQAYfVC+ghK7ArkIl6GhbsN1gwyg5R+6I3rT+IOchPvNpwE/I5
	 mIColAZGt1IHL727RYx9vBY49Xy/xosBo8DXBLScV/+VRI3w4PhzoBw/3Dq9Fg3XJJKo2
	 umhYsWh37pooz1O39hYz+Ue6yt8lixOssfz03NR5+r1T7Zd+6FLI1wFkBVLPDOD5rnoRE
	 lWgEXRu5ZEW5xNmqbmeIYepDI8uE7maSFhjT8H2azIRmnDlXlJttGaZK1BRLKDibFgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAKIG6lr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B0F606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 17:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAKIG6lr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A2161F00936;
	Mon,  7 Dec 2026 17:59:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666399;
	bh=Z6dkbGz77yONTQQ96Sf/P9po/yzOj714tpHbX1SyWpY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XAKIG6lrnLYZRLnVE2PzmB9Ma0dXj4/m0eHmwjpVUhQS0EMjqb0GGrOEHqrUPRPVG
	 2Lxs48XwYGxbef2If6t9+V/8+/FpdMs+zGKJigiusIt8HkXwdkaoxDNjJ+AfEgm6KD
	 WMOoaRTlocVTS6Ff/VeiINMCM0GwPzHRnlkYTlwHyEN9BFYgoux4488cxZsyxfjBhZ
	 mzGxRZ6guYCAfhZ6q/Ri8Gf6qyms0/Y2jn8xmAyHIm4WPjk21zHPzgkDguaTvuDquW
	 URTx539phvoABltI1RUrDF7A6Se8X2oUnxLJP32hfJLna+Kxn3F1qYKbLQpJtbJOWY
	 YKyDPq2+jntZg==
Message-ID: <sashiko-outbox-254677@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] perf python: Add a script to open profiles in
 the Perfetto UI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lalit Maganti" <lalitmaganti@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207161601.1483420-1-lalitmaganti@gmail.com>
References: <20261207161601.1483420-1-lalitmaganti@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:59:58 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("perf python: Add perfetto script to open profiles in..."): 7
  potential issues (4 Medium, 3 Low)
- Patch 4 ("perf python: Compress the traces of the perfetto script"): 3
  potential issues (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207161601.1483=
420-1-lalitmaganti@gmail.com
