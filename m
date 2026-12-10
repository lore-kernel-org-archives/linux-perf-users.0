Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918190;
	b=NE5/UwlOMT9KMheP6SxbwVAiOceCOXnt8D/dUgg1a9UZFTcOhXYB+F+x0yvOKr+SChPp
	 k/2ZOhEBPybj/xhGps+kVb4n0AqAVjxDlzBd8zylGgyCCExC9GiUr4AM0x2Mao+TTQ/mI
	 TuxtGlVrZZmIkLem0oNu0JSg1X7FBUkU5D+eGhPO13puvUqcFUOn/8HeecqFSKnWZ6mMR
	 +fwFgaQ0nL26XH++IFWxt8tElsHw2xSvcQJNmGjubTFMZ4tGGsI1gZsW9TOJEulQnXvrx
	 mRmxDkGuvNhxvrPnT5xvQOx17t3Jl0isnD1vdA+HkOho+SXjyf6LG8p8N1+XiWaRK0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918190;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DaesEnBafKFTZm/eUqYbbgWS0InD6N7hjjb65noGyyc=;
	b=jQeIKYiFCCT6OsD7fDnYbeUTSMrZNZgdTeMWgiPKdyr96RjTZLrZzzYVDz7vmCcxQjfE
	 ShNx4vTczC5atPqvY9HiQVlA4uV5CUPYPeBR5/acQB2tAiLrVgSWRZAsDAfaDnP1OEel1
	 JXrUFbVuibfdAx/4w5llcMZ0MT9j5a0GoDXeSNr1Kz2QcuVrl9gqKnEL5ugJB7kZO88VO
	 ZuExBBsQl7FZ6GNlGM59D4fDApIAk7W/w8us17CX9TYmpi6YzoHkFHH7EuUSvEcNYwTYm
	 0bgeuralxoUfiOVY9Pyxs5dEbF2UaXsN7U6y4j1gYBWXkVfdJGIP0/tTRBF2fq/PMhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWQx+RCV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D13C606A68F
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWQx+RCV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFC751F00A07;
	Thu, 10 Dec 2026 15:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918190;
	bh=DaesEnBafKFTZm/eUqYbbgWS0InD6N7hjjb65noGyyc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FWQx+RCVNk4dqUkJLWETw8FFgbKYBV/uSxYAHvG5UbdbLRug/ggUPOdF3MyEuFylB
	 +pPWB3kBmhfTe+X9eCqaw2ShtbHMLwVrjyEiPalfHkJ4QirL4i9nFd7izsV3GVfKop
	 Srdgm0ldHK6GNfs32bN7vpaLo9APqOXNSrGfoJysrzhvk5rvS+6xxoMg5GjVwQMrOh
	 8yA9wfU5VLFc+xLIwg6K2s/umwUtJ/vJ47iHOXPuT7UadpUIgTl/48eEyORfFtF+AE
	 Dv7m7sF6Kf8Hgy8gDyyH8Tdghcl5ammPXK6BYlSie7AEw/utmfrFiBHWH61pOgiVTu
	 omfwL41SpR6Ng==
Message-ID: <sashiko-outbox-261526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/13] perf vendor events arm64: Update to latest json
 source
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
References: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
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
Date: Thu, 10 Dec 2026 15:56:29 +0000

Sashiko has finished reviewing this 13-patch series:

- Patches 1, 2, 4, 5, 7, 8, and 13: no issues found.
- Patch 3 ("perf vendor events arm64: Update N3 events and metrics"): 1
  potential issue (1 Low)
- Patch 6 ("perf vendor events arm64: Update N1 events and metrics"): 1
  potential issue (1 Low)
- Patch 9 ("perf vendor events arm64: Add C1-Nano events and met..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 10 ("perf vendor events arm64: Add C1-Pro events and metrics"):
  2 potential issues (1 Medium, 1 Low)
- Patch 11 ("perf vendor events arm64: Add C1-Premium events and..."): 4
  potential issues (4 Medium)
- Patch 12 ("perf vendor events arm64: Add C1-Ultra events and me..."):
  4 potential issues (4 Medium)

Detailed reviews have been sent as separate replies to patches 3, 6, and
9-12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-perf=
-c1-events-v1-0-cd73d5864fa1@linaro.org
