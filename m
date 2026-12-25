Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798159846;
	b=PtUw3Yh6woC51YsfTP+tPTjDo2+tQTYSekfZlIjiEV1xesEMH0pimeTqKDC73+LgyZ1j
	 6wksFG2jxZ9pm+epEMev4YGaonMspESzW762vW3Z8iIssneBQHZ9uMdvRgEN3UgwIZ/jR
	 vI3fn58ul+n/1E/rvdtea15ckYkF6YCZjpCPlvTkJI10+jN7DwFQ/GxH1e9jhvgAhhnvF
	 XHa6sllYZdynPH/Zys+dJTnTj4BCi0kJAygmLnqyiTF5ogqrnPY2AiTOzeuuw7CTJA6km
	 YP2uHaAhtbjqpPmOXUE6pyL6D7Axxc8auvuMyrkfc2Vy2M1kAouWEOEkFq8jc/xYXqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798159846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LDywdkyX9/dgrz5lhNK2Dh2/oFGy8yt9MSa2+3Hft44=;
	b=KncDOA09gBE7jAsaornMjg59XvIV8WeaXpBQmmi0m1ksyiUJ38E7j0DRH3SCmI2N5Fnb
	 SiEgHbGeKIlv33dURDWH5H0KuIiGWfZ/ToKpL9phoDAv+gRua+967b3k20AWqIFWc/iEJ
	 cylE1efLdY6fYSVSoaNHtV8sY783bym8LhHG/Mlze4dzvr5tIGlPFRMVOMZUZjQB5Vhqa
	 KWLj96bipZW4e+G7Mb7P+NbFDHV2q9FNukCTkee49UrkeZXaUReCgm6Lk32JkCad5E3/F
	 NPPD7SSnVE7hBGb+l2zbhiMMSn2AAeumI/bCEMvrkl3BqNosrVt5unCJU0eFWyqN7nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTgkONKP;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D1D606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 25 Dec 2026 00:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1D1D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTgkONKP
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c56afafe3aso2379058e87.0
        for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 16:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798159844; x=1798764644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDywdkyX9/dgrz5lhNK2Dh2/oFGy8yt9MSa2+3Hft44=;
        b=hTgkONKP6nJ8mvAV8cfKq9UYUCvpeVr57ikeeWR7vNYb7+VH+1hUPdIEuFEbAz+NAt
         iKyilXijCLW+3csEqbeQzTT1/4u/fkLA0Jo/nfilY11N5o47Sv1IGhhFQ+a9VStl5Kwg
         MluZpEREt4YgsFoqDu73RdU+yaZqjeAVTM+QxTYUpdBEJVIjKbHxrcKJ45iNMeABzw5i
         FAxT6X1V/ELt3gbx2fquvflyFj3h+M/sAH4hFYpnfBfpcVV4FOewfzwAaGcrLlfee8cv
         Kf9ANUrtYl7G9GE8kVuCkfbkCYxvOp7zVPP/Zs9FeAK/OJB9zyr+PK2Ydk+gCgZbxnb5
         Wg8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798159844; x=1798764644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LDywdkyX9/dgrz5lhNK2Dh2/oFGy8yt9MSa2+3Hft44=;
        b=oBZytACeAltL5we95qacvzsoJZ6VuSKj5utMDi62xKXC/EB+ivcZxkKFJbJr2rLppu
         DPnkAsM30u75Ukxp6RHwmeyVI+09W1AUvpshJ1D7qpvft9NT6Kdc2ZzGAhM7IisuLQSK
         UbLuY/+PRihMQ9eiSuRIMp734J0QZpBKRv8LaqJBjhpYQz0gbMlTfzSJBZdKlNrZ4eJN
         4/Bphk1z1T/skTIJ343R2ohb1ieoV+veB051q/2do0mnt6PT9l1NQDUeDc4gFRNr2SJF
         JWr29a+c9o8CEfF2ApE7ZcWZQnd/voeYXcGEnxB/c46ctUcXnhcWxVWEgHUTbDCasjCp
         hNfg==
X-Gm-Message-State: AB4q+uGRKvfaJB8v0aiQ4y+UrmVpimV3U6wsgdXdZk/4edHVnwiX9djw
	vesunH6wWcjVmt9oDALlR83Kp7W0wQxERNdNIKgygb7nwOAAqCi4QYFdCYKs3jE5
X-Gm-Gg: AZFdTZcVOqrK8DK+2jue5RkVQNXA0y0ZtfcJG3gNbBjnkPaZFOjZbQbxb6RS3g+IPfD
	Cv805eDz9jbuOZ0Kr4R0RPUYn0TmaGmF+9dlD+iHi7Ln1pMOFPKsEMI66eEQy1O+nIBh8ZzudjA
	7iKh3T4wEAj70Yiyl/MqpcFnbi5mOsePr3/BhMe92EwdBRT2w9Ty0M5bmp2dZ1igKyQzJK+o0z9
	9ZML1uE392G1xDrUgwz+GTIvA+uweLS2ByBwKCRC5WU5p55QvQLZGq+5qfNZuF+iOQMPQ6NOn0X
	o+dcjKncJGHsDw2P4doFGc2CzYkbW8AAB7nUgCG6SH/m+yN9LekdnGvQ/9bW5ktYhYa2wjaqZ7k
	mFKSOdqhZSycg/OcARqVhgPzVf/tIPDjJkqjpdPg/beePAqfDhmiKOO/Z7AMnuARhBl7bzfYjyu
	vJqefDSc/yz5MlKCRG/uXEQEQX85UAjDwY1nU8VbIiuwEWqiwCVcIJBSDyzgADBjOf8NuIeH0N8
	DHm5+7i+wiaX5GEG23iFoJzFNfzFrE0Kca5s+unBq0WC4vRDiweHS6fCVvNz5ndziOCGPKoQ+wm
	wkd5Y4dUl5Zho7DTCU2SW3GVb0SXc2mpodnVxnROnhW3pN09BjZOY3PJ9ROFGV/YYJtGr/e4Dw=
	=
X-Received: by 2002:a05:6512:158b:b0:5c1:57c4:a756 with SMTP id 2adb3069b0e04-5c5a3ae5954mr2170945e87.9.1798159843776;
        Thu, 24 Dec 2026 16:50:43 -0800 (PST)
Received: from dschervov-lin.yandex-team.ru ([2a02:6bf:8080:18d::1:2e])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5aec92b76sm1486342e87.71.2026.12.24.16.50.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 16:50:43 -0800 (PST)
From: Dmitrii Chervov <fary.ru@gmail.com>
To: linux-perf-users@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf build: Allow NO_LIBZSTD=1 with shared libelf
Date: Fri, 25 Dec 2026 03:44:55 +0300
Message-ID: <20261225004455.2557431-1-fary.ru@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f58d85a2-07a5-4ec6-b4c3-662c2e78fb60@linaro.org>
References: <f58d85a2-07a5-4ec6-b4c3-662c2e78fb60@linaro.org>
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

On Thu, Dec 24, 2026 at 1:13 PM James Clark <james.clark@linaro.org> wrote:
> "perf.data compression" is probably clearer

I am grateful for the suggestion, James! Will change it in the next patch
version.

> What's your use case for this?

Actually i was working on the other issue, and while fixing it my eye
caught the comment about "NO_LIBZSTD" flag. This was curious to me, so o
go and try statuc/dynamic builds and see the contradiction on practice.

> It would help to put it in the commit message, even if it's just to
> fix a technicality.

Of course, James. I would add it in the commit message and remember for
the future contributions.

P.S. Please excuse me for the message with HTML...

