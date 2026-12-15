Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797371379;
	b=g5KxSFSZk7bU/OAzVT8jg26OqrBwC39k1DAds+aCclEIKYWuAOS/2p2+dUK3EfN3SEGC
	 JXoFKyxPAZqq7frGPChePkMfFRhyVt8CMoUFNaoKsnq31FhniTVxi/PPnY2/sp4k4uaub
	 O8NSdKh7S6+SaQc6/m9vmevfhUI2eCAMVRvdhOjU2pAvcnZOjNLrqkARzIbJYFCEZ44U3
	 yhMG60gLLIq4b/JtCJXCPS6y1MNvzKyc5Wtl1CTzwTdtdlE3jAnY5h0EN8xUQFo7YbOJy
	 aWEFhwbbYANEoDNDrzPYHPXWR0tM1giEvOsZKvd94wsd7IYbYDCWkUhI57xqElfDMqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UO3l/UPbMd3FrPWgUoq4BF/HnAaYc5TCmuZm5GzEaZA=;
	b=H/S2EKXOyNotO+Zk8dgeItqbydvZktZ7bFx4vX5/RuXrhzEQ1lK85uUdwxSYPT7MlhpT
	 SJ2yz4skcm7Rc+bdjY/cjnXcSmgy0OShysj8Xduk1Vq+nR8/v6/2JEyRbbik64V81sNnq
	 /4Vpd6PET8ipL7rG3K4eMNMRJDTCjwlmVJeY1d9DwwDLLOCNYJt4ozAeAo6QsklmovwR3
	 NoJViquulvE5GTyjk5W4spepF14lAhWY8nRMOK2Ht6Os75b8s+yfr70UoTIA6nzwOlXm5
	 qgxdgAR9wTLXvEzkkFPuj8yZnEcBd+K7M4bGrkVMl4kV0dQIOQAnCszdvLmeVz8VQjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V+v779sJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7012606A6B6
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7012606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V+v779sJ
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-560369c1dbbso29941cf.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 13:49:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797371376; cv=none;
        d=google.com; s=arc-20260327;
        b=XWDnMV9n36qAGeGjeyU544p/xBS7lvb9uNIm6wlguKZRd2UGP2UUvXIysPs83dr4+T
         R1qbOh4nyWEqLjOWLbF4V+zBQe9I133cclgL5cZPZe1NNdECA4tlJvxDYN1cpLZwz1z2
         djbX0uVfwrIumcCl4dY8Zq45UvLzsjqSk4FfZt4c+nfHXJWNlwA6G/p8kbiTM66IaPnD
         /9DDbYaqi2M/KGlMB6gRyp68QjHmR+KFfSpgV6b60xMgjiRx2u5ejWGOjWx2JpC/tkM0
         Tjmx7avWuIf0eaReSGNfSHYHgQayy/OkvUYrmUKWtvfx12IZg/2ADRKZwNoPL3RgYBdg
         0e6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UO3l/UPbMd3FrPWgUoq4BF/HnAaYc5TCmuZm5GzEaZA=;
        fh=0zVHGC//SC94CWFKHtFt4lnskmkXkJNNy7lE0FDd3Ck=;
        b=J19+a/Qkt0QqX8SD3l/rh1LJC8lmesmcArDzUSv6I9M6LWEbRMZ8jaOPEv7iYsjnhu
         qUelnXqrtwjqpopc3KiqMhkA/acdV7EHituMGwNBOwF+ma4Hu90mWvw/gRPCHlM3nC0a
         cp0snqetXbitf35Pl32NmWOkLGS6LeXvxYXx1WWG0cGKnVdTdbjRFukuhEgqNRuvWdEP
         e8yVCdOFTLmHz2/xER3XxgfyfBvOK187+N8U/jUSZRNJPVrkZXGih9Co5LRePswqoTbA
         Kk+bUmlphXsAX4b2zbv/MyGblYQt16Z7BmhlXEHITdcTCKBg/qc6YLc/6bkZbGaoZyUq
         G4BA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371376; x=1797976176; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UO3l/UPbMd3FrPWgUoq4BF/HnAaYc5TCmuZm5GzEaZA=;
        b=V+v779sJ6sJFZbDCsDdYkNE1xe//v0ycbRmhPyn0a/b8lufhQxqgrcbwi+aryUE3iP
         UzWk/8pbpGXRGgPnYVZxjwArtu4dWWf+JY9yvpW+GHdsoPzbjBgPaYCO8w+Av4EC5Itm
         c08AbFIvbWbFWOoUHFQXgS9zNUGCse2IixMrAw+8ClrbUhP43nEQ332gv0FaDkLDPYqf
         hyjS1VBGXz9FqHK43Oxsvn2KChIrxqv/MmYvE2FJbUJt7M78zqZdaPLQ99OcL+qomfu0
         7oiAmni8VAUTVTrU0SW409lDNPu8OkHwuM55SVekBdBpXVPQ1CZSO/eFInxe4fuEDwIO
         j6kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371376; x=1797976176;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UO3l/UPbMd3FrPWgUoq4BF/HnAaYc5TCmuZm5GzEaZA=;
        b=o++JLk63ezx/KVPMiSNDGxJoxmK/TP86Y/TTVf2Md6mxRmnKkRWbEcOjV4A20g6WYr
         7xI3o4c4tRa9Vkf3PASrS7rE64tlQKq2xCNft35HOvM4iwrTSp0CI6PJiKl2LZYvE5tc
         s4HhGKTSEdjkCMrC3p7MKHBD3P1zMLn+f720NCEN5SfQUDKUzH1tYSJYGMZpSSwFkREE
         4Rgcnai7vIEJhDIHkxVuxEhlx9aBR2c7QAqJnkyq+tZ3DZyO47pJUs7tFMpRLliMh/Lf
         3eDa9Rlt4lI4OdmXYBW9WXYsoLfinP3wqAZ3dHjgdBfAlwnPhLpjp5Xdpp3+SryGImNR
         JRhw==
X-Gm-Message-State: AB4q+uHSp87F9wcOp4NdgdrSs4ohMiAJQz/CBcOcsHCtXRZvK8StjhiV
	IcZE4XFvx5I5Uy1r9pCxOGTnwMQDfs9MHRxUX6CkVQl2fnw4qUP+UsFdT1ZogKSFd/+4feA2GiP
	qEZXuu9FhjxYk/wchMEg6Prq0JeH5OGYBrdbblxj3ApPJhCSH+TO1hGg3
X-Gm-Gg: AZFdTZcegsRCHSkn5ROAN4nVe4cF1A/A3Kg8JPCWYzKvRNT8Y8+lrSoYUMQpZlO+O58
	SW4Is3E9OMgRyrStLNNotthc9evk1KzDGFibDiz93JQU7opUtw2qdR2wcrzyrFInYFlbQCf8nK9
	XNCZTlMVD2BLo6oHEdoA4zg/YF2Ebu55k0zoYaZAvHU2iM1pTEIm+FsP0p4+XoL/AQN55fPtamc
	FfliaLSEzo8o2hziX0J6RwaS7cYHUZkRbZvoNn2rCds9sVzqc4Ls91DzxKAgqDdhaoglvgST2Hn
	3KCPswN/jsyLqvG6o655UfyO3r5ZT8pMmR0Pg+/mY2dMBhD907uGVVOvrFAmNO+Tt9N+iVVL5Gw
	DZCqTIND3jacFD4ny1fdb9i9O+HqEkavwBdO1jZsPvWgqD1FxY2vkv5EZC2NZaR6VmvEeUcG5Wv
	W1+8/YSzc1CmSi
X-Received: by 2002:ac8:5ccf:0:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-5603d71b154mr4291431cf.7.1797371376026; Tue, 15 Dec 2026
 13:49:36 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797367001.git.irogers@google.com> <8c98118864f162d6f24a0a99d88541ba0f7e5006.1797367001.git.irogers@google.com>
 <sashiko-outbox-271488@kernel.org>
In-Reply-To: <sashiko-outbox-271488@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Tue, 15 Dec 2026 13:49:24 -0800
X-Gm-Features: Aa3M54rq5vtiebATIvOR6LQY7pxxmdgZhwldGbC15EnHJZXg2CKBi1U0Up5gxT8
Message-ID: <CAP-5=fWRQQd+obXWq8zkMyuPSQAi6q8uXQWLqUzQdubKhjFA7Q@mail.gmail.com>
Subject: Re: [PATCH v2 05/11] perf vendor events intel: Update diamondrapids
 events to 1.03 and add metrics v1.0
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 1:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf: diamondrapids UNC_SNCU_MSG_RCV.VCR_WR UMask 0x100
>   exceeds 8-bit format

This issue is discussed in the cover letter.

Thanks,
Ian
