Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095883;
	b=Aa0h7g7OSP/mEbCHQ1v96KNwbSSclzEvHnHoCjjHXAp18lrBdBLrinG+zEa/tg14taJs
	 ijZmyodSkb9o4+m/nHG5q6cg+/00yjaU1DiLEpIgieJTwpOnYFVZ6zhYA7QRxtiO11vQz
	 S++IcKqq726cL4yw6ngeuhRj37z9uXXJMRCyFdDmjQe+spMJtTMoe0f9tZJHZqPv07uJn
	 6oqCigmtB10yR51rSN4OMjwjHJfQ0ViARVHpGX3pXtMkQXD+iCt6PSnNyFc9+e4KUTT5/
	 sKoAbnTW8qfisEQnKFBfUiIgixg7Oz3iA7ltlL+dpMaz/9PjcHuO7luBbyGCPB9+TmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=skyPv72lq4ho2Q8Twt+MVWpVzpTQdpsfNccAd2Riqxo=;
	b=PBgaeb0+Rn5nXxYcpIqljtV6DaJ4KYnaz9dvgsWLDNPwT+/C9We4MyCAyqaxchMsXvWT
	 O8DPGVXlcQeHpvb21Eeewn5Xszk5q3m7ech7MyxvkFwXVQ520vQMVOQHY7D+acDLHDxU8
	 gsV8ceqXxpjIlvTxvQGOvcDOeQ0HvJHzG6TF7OlndqXaJXFqKOGoFosx+4ZMGZ9VJwXJ/
	 pspWNsMKMGa/MB42HCpNp8BrZqAi9k0aaGwUXi6g6LwZPq4bHL6roYHV/asSBR7yzDVLU
	 9cKXBkJT5bJIJ+UV12l2htVJYNNQzkUlq7+gey0bvNMENWXWPkxZ7MK7jDKbQzp/Cdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMxZ8qbz;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FDE606A31A
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 03:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83FDE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMxZ8qbz
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b6b22be970so4211111b3a.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 19:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796095883; x=1796700683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=skyPv72lq4ho2Q8Twt+MVWpVzpTQdpsfNccAd2Riqxo=;
        b=HMxZ8qbz4o5StcYwkx7qUXxst66RKMG7o5hMoRzQOKGXNnnfOc7l4cmPGB+/haS4Mr
         a46bFD5EZ7jpPtPIq//l4rCfi+E99Tc8CmbiPQVOAZJFexWQ9Aw99ifp7y5Iqmo+3DTS
         5So1svxIa34TXX95crzDd6LKUI37bszqygWgmG9qz9viIIR8wTFshCMm50uVDEVljnR8
         MWEAV8q/zESUxmqUgHIn7fkPA1IwAhyMgUQr0gmmaD9P/labclfkXd85Gie3NXeywFkT
         R1w8OmcfBobmB/hfd+K2XptHUAu7FTqw8vK6LFeuvZwVZXOreMTS3wtnLruaL33o3kcb
         cjPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796095883; x=1796700683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=skyPv72lq4ho2Q8Twt+MVWpVzpTQdpsfNccAd2Riqxo=;
        b=RRVdXJKVo6NppphqpZmNZHWm4bS97M000ud3oWGLzQF8CzJxJI0kAmZjeDoPX5iYb9
         L4Qt4hbXw2AA1j2J+4uFeb7V6QBNMi7WETXbVKI953FeyFXicCHgwYXdLCTCZZ6bbrTq
         jd6QzSpQNDhamJf6AhS771tig6i343x/iGIs28A3SdN31/ivpOn1Pd18zLMwU5kZmhc5
         N1/3wRsNd5npa8SJV3oaPKsxwAMGvE9xKxeYWF/YD7bbdtIizu4fkrL0wlyPmdn7Tdsn
         um6BNCF6d8u4Sn9ho2vjIVDqhuT12jOMi0D5aiF2jArfCKB/LnbXio9zGe4s0toCXYRr
         UmMw==
X-Forwarded-Encrypted: i=1; AL+hErF51/bb0+9rLJgeYsjCeiwk/QoxABsJPyh59kexfBJVQdQ9LG7SduVdVE0ZgmKlqe/7wJvhDZHzdgjoF6PWWIsW@vger.kernel.org
X-Gm-Message-State: APuU4Z+7ahyM2gB7TfJLp/TV+N35+VYItdylJZkyUOYxI5EnD3Rba9pJ
	QdynKrxY2mjqgmHBf2uimi1KS1PT6wj52RohlSnDV0iXeM+R5lkBVq1G
X-Gm-Gg: AZFdTZdce+DwlaEu0e8G5PFPXNeRli0q2Yc7m5QUSWbAT3j5syZAO2+HnpLAnc0tqIO
	9Xaps1P+H8pXYD1zVGt7dcJRHHp5Q1sU43/mTzOodM8VA7CEWsHEWST0RoyEiPysyo3gSZRIc7T
	g7zKJ39RkDsr4JpOx7VbBf3m9b235JH33/NQQbT37Dk+iFG2vQnHRevjlFJGdMo6feyGPe+QgaM
	xJVdfKBeY6H5CfS1Yl50LRITy1CJgGAPcz5xOEyHZWvYQ9LM0mPCvv/CKJARhQ1NZaElOzSp7Oc
	T8i81pm+gkgwgwa4mP1eMeq3m7ALygd/wHvvCGpFyy3M6gFRWP1yd4LodJ1RWj9KlNCs0ZZySiQ
	wD+wzcB5JCzq0N7EKBONqfpAUAu2H0+OQCVyWfytXVmSvtwEYxH6GPketMqqt9jcoBpf9ty5qYf
	HB+jJiNt65nu3qSLSU2bLcld85AgmSfV8OIo1KYVVClkeH7blMhzakIBtL0TS7LLohNC6ulaOX1
	MiNuddFPfAXCxN9f8IsbPmT7ywFlIbMr/h6I2+nrreHbq0uj0h6Ql8iDRZu6lH6S6ir9GU5DGOQ
	82e96HYiL5Bx8jP0TLRJHe02/zTVdIaG7w==
X-Received: by 2002:a05:6300:614a:b0:3d3:ae1f:d7f8 with SMTP id adf61e73a8af0-4014cb3ef9cmr38897832637.24.1796095882785;
        Mon, 30 Nov 2026 19:31:22 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea7c29sm18800117a12.1.2026.11.30.19.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:31:22 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: james.clark@linaro.org
Cc: leeonion.muyu@gmail.com,
	leo.yan@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	robh@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] perf: arm_spe: Validate the data source filter per-bit
Date: Tue,  1 Dec 2026 11:31:16 +0800
Message-Id: <20261201033116.2453769-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <"3dffa952-9430-4947-b2b9-9a826f1cc938@linaro.org">
References: <"3dffa952-9430-4947-b2b9-9a826f1cc938@linaro.org">
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: leeonion.muyu@gmail.com

Hi James,

I agree with your analysis and suggestion. I'll withdraw this patch as well.

Thanks,
Ping
