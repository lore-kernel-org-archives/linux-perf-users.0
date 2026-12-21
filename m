Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821237;
	b=OpGWgWKJBp2lRn9FSJLCN+59naMK3YDu+7J3aXrz+mBHpCtDyUu/gO4VfPKd8IiQO3Pk
	 3ybZDTYgrlyFcuEqpOXxHgDaIbxVJwWO7mczLWHUlKto6rIBDBU+ju9JY2aEoKp7Ae15U
	 B/qJTdd1uraui9pFbBjJge6dPw5J6Kz92T1X9IvTb2eOQQ60wAsF4ed6lD9LJfPSP0aCg
	 zDf038MZqe8npvoYlJPrL98GnWpwKVJB0zMlOCDgsUxF2E6Xz2PeHoro1tNQpQxZnd4sQ
	 XDQyE9h1s3djzlKrQriSsxkZzvFh9s83/1rGpeG1k25RlXY3YKiyFPTKLW7kDvtRKqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821237;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fS+9aHzaGVGTeNeiW3Mli8Z0Lr+wpS+34Yala786+5I=;
	b=mP0FGl/Z/1Qku0NadOCVkSBqYNFRA6wjM/SiuZth/b8l4aNOoK32P94qeXTaKzqlyagv
	 4r/2uCoYDPAAVO9hmKFFcunp7+XMrvL/oo4G7SY2IA5MWY88/6JqQESc4fT1JpV9+5yQt
	 2UMFCyWJL2HzXxufm6gy6ivO9QW2DLU2l7iR6Hp9etKAnl0Zq7u7G4WIKcKUFAQscNzDA
	 tb6sGfBiE+zaW7IndPi6vHnBrRjt079JAxj/Tv0L0YKKmL2S1WdboiyYYHD8eZ/MdPcOY
	 qCGejHc8/s4Wecxj6tbI19ZXqrhmIlK3yZsP5cji4PrSFhER1nN8hUpnYBgLg0yG/3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X132vs43;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B57606A337
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 02:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X132vs43
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC0101F000D9;
	Mon, 21 Dec 2026 02:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797821237;
	bh=fS+9aHzaGVGTeNeiW3Mli8Z0Lr+wpS+34Yala786+5I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X132vs43YKCpEIf6rXbokB60SdszYAEXcVw113ce67rZtG2B+Ru1MT1ZkeoVsDF30
	 KQffP76g/VTZf3D1AEXEIX97P9X0tmeeAPKrXSY40/+Oh8Fjg3p0WfzUP/gxuwhUSE
	 5kjnt2uYn7sjHYlO1i2/LRZ91XkaSnnnFbBkwbyKendPC7Tr1d6ZxxDAIjjgKbFn8E
	 3ghVpKDx0orBOKYbJeOBURZmZ4bw3C9ZB7qxY0A7pPCMvainEhv1Uv/PQCHVfOb9yF
	 cAiR9hD81Q+AV1GFQ8kZxV+EEIfvvkl8k0lGERhL/UmL6dG01aiS++5brdJuQ39Zyz
	 WgndQXiDImmJA==
Message-ID: <sashiko-outbox-280876@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/9] kbuild: build the userspace tools in tools/ with
 the kernel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261220024640.1480089-1-sashal@kernel.org>
References: <20261220024640.1480089-1-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 02:47:16 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1, 3, and 8: no issues found.
- Patch 2 ("selftests: lib.mk: Do not print the build steps with..."): 3
  potential issues (3 Low)
- Patch 4 ("kbuild: add "make tools_build" to build userspace to..."): 6
  potential issues (3 Medium, 3 Low)
- Patch 5 ("perf build: Add MINIMAL=3D1 to build without optional..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 6 ("tools: build perf in tools_build"): 3 potential issues (2
  Medium, 1 Low)
- Patch 7 ("tools: build kernel selftests in tools_build"): 1 potential
  issue (1 Low)
- Patch 9 ("kbuild: build the tools selected in tools/Kconfig as..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2, 4-7,
and 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220024640.1480=
089-1-sashal@kernel.org
