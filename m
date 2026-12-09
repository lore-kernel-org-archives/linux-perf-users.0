Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804272;
	b=Q+H0vRQVhgiy6HoziMtf1dlBbYjCg0pW0l5L8XMYD/fLnb64+58xfRY05HSxsqnhL7YJ
	 QdjyiDHtp7M1r5HfaQPrtHqy1QF6sOCnfQDHckLeMpXSMkzkfrw2VdZUUVkiXgAQcAYC0
	 zG3RrPCe2OW5d5o8/9hOD0Ml/M0pQKpKXS5d4APbpjvZgZPfACkoUpd8hCELuY683FJqp
	 lXASkhLqRG7549tWkeByFRenMuaG1u70Tzx28OPm++XwM1C/+02+6S+qHCyeR1j91PusP
	 cMVlUGA/6EiDT1Y6IR3awq69Q/dSPmKysYlIg8IfGv8ixasySyDcH0RfeE0nduTIYDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=Wob9zTiMmuQu4cR55eGD0KHN0fR1OdkF7yy7gSrwYmY=;
	b=4iwfxEjBnCU3LQzLkNzT3FBiQ3e/LdKmtkxWvj4b6iI3YWyq+cIlGlNp1PyTJbADJcNO
	 49qHuFyIZXUBE22KYZYdDC+65qlVnC0GA043hpM0VPEtYkuCzK2ldh8VaikdE0FNxo5zY
	 BFRWHzHuX88ZXrfEHHWLYsZpk6Gq3yw3JwfWXIOzXCpKm2gp5HT9HTLz8fYBg9y+b6iGu
	 KYRTvSMRu5HdG8LtGvMSGRddDkBceXUPQ1idleyKKMj6ZuBgzxiXGR9SqcDxTooN0SN2E
	 ar6rNxN8N7+zWO2DhzrozLveap7eYs5RQWg/SiOo6c51LwE7e0DWMs2FggUG3Q/LiQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSNZljHb;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADAB606A32F
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 08:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ADAB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSNZljHb
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so371790a91.0
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 00:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804272; x=1797409072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wob9zTiMmuQu4cR55eGD0KHN0fR1OdkF7yy7gSrwYmY=;
        b=xSNZljHbIp6P1hFHj2xKQ6G7Euqvj7d0TZ2Tz4mCbN8xd3wx5Ocbc0UUdAsuq1wY3p
         fe4+F9hhp7Qse6WgQCYLJ0xPSbNRpANRH9ovyXD0iomxB9usGshiATEQzG0eQ5vVk6KN
         21kvNUOegEv07QL5y+aeR/+cbn2yj7BuS5bHh9eBxV1mxSCxCNwiaZ/NhHxs9EUNyvTj
         0PVVNZkUsAy4KVzK4j/QEEbtjxK3dAG9Ac38PuzvEZkMfZSAmaZhLktOm7sIAlMpY6iC
         FVwn2SKtSg+IriclDVJGk9VopWIIHqTnrlQg6y67cJbLz8fFz993hJ5gOcR5YFfzhOlY
         vqHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804272; x=1797409072;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wob9zTiMmuQu4cR55eGD0KHN0fR1OdkF7yy7gSrwYmY=;
        b=CgcjZU8hA9dm68hMd5dIfTH26GbwDqia1Rlfm5TgDC6wrkKSfEBOEMihbgQtI7HUla
         gseZhyX1Rsy1/u84IEv4qUG4jrKsULGohiA9sV4kQaY0o9LLOMiZuzpgfXnAHRU9910X
         fzTitdSTOdmo6xG1KMBmQNfB97li9YGsrLd5qorBR+Ziq7VlRCX7nLHa6r7EItBlWC9m
         rdKz9YHqRLpYB1JGNR9fyH+mpGNDx+5NeZ2CFpB/EOeQ1tihwCUO+txxENj4Vp6h92a+
         VTk/oH+NoI7U1bR6On1nu0AIZYgIB7e60H5fe7Rl4+8pb9dzqgEYpfG6tU60uYcQPWi1
         Je+w==
X-Forwarded-Encrypted: i=1; AL+hErHN2Vq+WLZSj+3tpyyqCFOB9n72kph/kqvFyH8I3M50gAbb5q4fDngvcHiY9cllWVIIOcJEU9lvx6yhrBOM4QiM@vger.kernel.org
X-Gm-Message-State: AB4q+uHkQA+Rwn2Dnm3ittFmGUWchg+i9lnN4M9drtfNhQ02bsrptFjy
	dMfXviU+e8/nwpwpAjKUR8noMZ9J1tSXyh56bORM0OJrGE4MuXxRPxK0
X-Gm-Gg: AZFdTZfYqcW1ZqrsnySxx1YVDuwVUeM6Hma5jHrKxU9VnWM1ytLbAM19wH6JPlVqsh3
	cnGw+JJK8wIWs82DJ4lCQORcYRf/ef7w69yQyPX2MHVAoZnNnspUvcjCytqev3uJcEjEwifOiiM
	EH/unulqz+l4HZfutSClFS7Dq80L/yt53Rn/7Gv9NovHgd29kuTQTcVZb1dodwNjfXObP1weK8W
	hdOWEwX4KdUQXt77rN2mLAvuZccT4MIApvUSwSt7sQCQvH5pwcb+fe/cdvQgsVip+VtMU73LTIS
	R/a6pmmgDeNFyt9sPJBv6zHb77Ow2ZT+Dix3iTrIfcXSjcjPk9mm7sFEknHHg9HHlMmjUat33j0
	e8jS47wMcEnnqaYlGj+IQo86072ALlMY8RCYvLvdk76X47yMBf2Roteqs2rEiHfaRRK+5AdHDe3
	jrRz0it+LUGHi7vFTeeHsdKB4vrlbDIIGtkxL17ewJGUnzKxIg3yoaXH9MTJJDelZcKyMseR2y5
	OYC31HcWT2pVjcGtd2H+YER03+vy9DqsZqKnjWH3SOKabAuMdBI7bnALXsst0SiM6wKpxjBZriz
	2gwVb0+x/yIMwJOEK1TFAKjwnMoqQPEiqPW9gFv3rLrBWQkwYlx042e9YkPHgeA=
X-Received: by 2002:a17:90b:52d0:b0:3ad:47ce:3876 with SMTP id 98e67ed59e1d1-3b86f85719cmr2187833a91.61.1796804271710;
        Wed, 09 Dec 2026 00:17:51 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([139.177.225.225])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846509d0sm1070095a91.14.2026.12.09.00.17.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 00:17:51 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: SJ Park <sj@kernel.org>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: David Rientjes <rientjes@google.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Fan Ni <nifan.cxl@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>,
	Bharata B Rao <bharata@amd.com>,
	Wei Xu <weixugc@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	damon@lists.linux.dev
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Date: Wed,  9 Dec 2026 16:17:32 +0800
Message-ID: <20261209081732.5855-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209062805.92250-1-sj@kernel.org>
References: <20261209054944.88433-1-ravis.opensrc@gmail.com> <20261209062805.92250-1-sj@kernel.org>
Content-Type: text/plain; charset="us-ascii"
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

Hi SJ and Ravi,

On Tue, Dec 08, 2026 at 10:28:04PM -0800, SJ Park wrote:
> So I'd suggest you to continue prototyping and RFC implementations of the
> extensions for you, without waiting for milestone 2, as needed.

I'll follow the hardware sampling work and help test the CHMU path into
DAMON as the patches evolve.

Thanks to SJ for clarifying the plan, to Ravi for putting the CHMU
reference tree together, and to everyone working on this.

Lian
