Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844420;
	b=4L2MFw16z+I+nbbEYSFc9NcYKfkZiTW0Vk5VqDhtJ7WsKr41oZtdguv0t9i8Ot3QEwKr
	 CQauGbmJeqaDzx2mML4vcqwO1XqESbPHW214W59ENJwEcmEsS+H0gcFBTIccdugBj6WZJ
	 3xCrx/HNenlBEGWE7+O7AGwEX0s1/Kr6OIlYskXGnxvAYD3y7fUQ3frZX6RrTXUaJR3jw
	 Bi1O+WMhrAIF4+o10qf16KmzKyyTHqH4HfErxLNqRiL7iyqJolZXjj5Cp3BoPfnKPsMZi
	 ztt7cT/9sdGFgNWjKSuAK5kiz+mWeluJqirVi7f197Tso0BimFFKunk8mJhbKKfZxog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844420;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L/9ozKRGWbH28RuTrCqT/jLzXjzedjTGRSBbqSX6QKc=;
	b=oW9tCoQI84xBx3lBMoWOcBYxYsj1Ort8u7q7D+etJwjr5c6QaPCEJV8/uyZFhn4P3whB
	 MB46QnB96tgPNzCfc63AzFF6Rh/J0mjU1hNydpHOjs9gKjk7cM+ZXCfOQ89XnFqL/NDs4
	 lJZ9XLEFfRABWZRVpDUzdLr3v+CmEbNLO9sfO0a/VHhWkf1FvsxqmH+PJdZA2OrVCBR+9
	 HVOXCFInV5/4N+i4sWyeZ9l9tF6gwFZNNANIH7FEvHMGZtrEGA+Qx/93Y1y7DTg7+88ds
	 37tCooY+NdrHUIZdNnOvZ8V90Sk1TYJLruVNnJTPbM4JyYfRqmfJ3lEXSxNXOMvDnzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxA1Wy2h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA81C606A699
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 19:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxA1Wy2h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BF0E1F00ACC;
	Wed,  9 Dec 2026 19:27:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844420;
	bh=L/9ozKRGWbH28RuTrCqT/jLzXjzedjTGRSBbqSX6QKc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fxA1Wy2huvPdlv5tT4oxuACAFg4Qw3uSl2Y7HZQeAM0RnipklTFvKe6KLVsjYrMd+
	 9DSamqt8XMn+vSJeOAAlqYO8HETCwRk3ZQyV12jF9tOGj3aA9DIuWmGQzv0SmsWBzH
	 i/kuPPZ9dlbdn7TG6hWMxseEM0zQaLDWlsaak55W0y7ka6RvBs0u1rPf+gBMcj1rsO
	 4C5GnfvCebZHIfw07ydZ9rkLHOslkHQlvN7GHqTykdDlJNR1F0w06b0HhgbkqbtF+b
	 G2QA50tlkOqwK1ygOlCGzf9R1/QvivAbBoXYGAzvQVCbUTEeEdfSd5EK684D2yf3/j
	 45WctaP9Cz9oA==
Message-ID: <sashiko-outbox-259470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/5] perf annotate-data: Cache the per-instruction
 data type resolution
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261209191012.27403-1-acme@kernel.org>
References: <20261209191012.27403-1-acme@kernel.org>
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
Date: Wed, 09 Dec 2026 19:26:59 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1-4: no issues found.
- Patch 5 ("perf annotate-data: Print the data type cache lookups"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209191012.2740=
3-1-acme@kernel.org
