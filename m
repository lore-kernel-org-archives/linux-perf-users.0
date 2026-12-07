Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665704;
	b=bzVaYgv1TPolIGAoi+a57L1nc/dtV5KcJe5RZW9VzErSu56t0y+7jeVii/SBvms+RD7n
	 8ssoQlrstH0Zao5XtQPbxcbgTsslgZ6drDsXDqoSaNDrMnQW5pcSpATQf4Uk7Sy38Kyc7
	 tFvDJIOLFeOi1Rt8DXwfkxkiGig1gjR0UOk6iQt5IMle4ym9uqGD85nd3QP+9jCR4wuT6
	 Z0d4uBPby61e+/2mNzRJ25hKYb35zANJwv8sIJEf5w92Yrcjpd3rE3MLsjtfzkP6kHoEf
	 aVOhdRSBAAI5kgjVo95EZObwBrT95usD5x2pd/jX3emvJ2Wn1y/D5TNXetT0c3JlO0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665704;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=eJkstyPDwbJedBHsDcllyHb2GQSBRBFkku4xut1WG7s=;
	b=fw+EcOj4GF5zmAuEupFo3xqQ0uyCfh/gTs7OEgCI8+kSgpzvF2kEMVpwzkZxr2/LHK6T
	 6Gf5wqgjtnIuXqNiB0vv+YK6D7D1H8ceIQw+INGLMeETav1GyeKNKx5slA8tXBbAc8uOG
	 zGrhcDivPYldN4XJeTOxW7G+3Z9TSaTbN5OaUf4HeJgXEuBDpsZ8zEn2P64iz1fba9eFv
	 iDi7zaFK40CkMpudbAw/c5L/8SqLcyfkMheAHl1QK7eTwNGY/KFVN/z7xQlfq9wbgLCo/
	 vJfg0XrPEpgUhJlg/AwTELchP0zN+C4D52ShEjqNSIm3AAlvyNZhurUapMMvIeeBlew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOQnSF9l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88540606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 17:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOQnSF9l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7335D1F00936;
	Mon,  7 Dec 2026 17:48:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665704;
	bh=eJkstyPDwbJedBHsDcllyHb2GQSBRBFkku4xut1WG7s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mOQnSF9lt3IEsuMpaisfq+DzqI+Ty1iOzwUgSH4nAuyZ59HinEK9ilQbARVN0p4bn
	 Kz9LJFZmEPiWAbCsqXf816RwH+vGojMfjZjXfIoUhCbiviNhuvVOA2wNuKQoQiXEuV
	 yc3U4RSjDEABfyznApLfDTAFw4p8E1wBX5Q2czcVhFPCnGXwLWnhxvcU30BdaO9J5S
	 nnw4mVQrfeNWTsA7kvRj6mSe3kfp01vzByHlDSKCyhX2I/N845W9NGqtmw6vPZ0m1b
	 Ao/JVcoFjZaN1Lg87h0gm1NSkhfx8vn0sThA6TwE/azhhurwjkTwNT+exEcRX9KHNv
	 6NFyk8n8Igvfg==
Message-ID: <sashiko-outbox-254653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/5] perf python: Honor more perf script options
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Remus" <jremus@linux.ibm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207155926.2451656-7-jremus@linux.ibm.com>
References: <20261207155926.2451656-7-jremus@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:48:20 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 5-patch series:

- Patch 2: no issues found.
- Patch 1 ("perf python: Support inlined frames in callchains"): 1
  potential issue (1 Low)
- Patch 3 ("perf python: Honor perf script --show-kernel-path"): 2
  potential issues (2 Low)
- Patch 4 ("perf python: Honor perf script --demangle and --dema..."): 1
  potential issue (1 Low)
- Patch 5 ("perf python: Honor perf script --max-stack"): 1 potential
  issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and
3-5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207155926.2451=
656-7-jremus@linux.ibm.com
