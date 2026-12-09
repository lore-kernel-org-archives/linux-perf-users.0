Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849436;
	b=da1SQ6NDXiO3oKYJbduuuQ+QubLUPyUebTLDw9iPbNDPXT/DSSIQF+hDy4BkR/EzzcuI
	 9nP7LhBMqy4XIEWFcONurmtb+i3+3QnNpfVk0XiyWaD/p30PVOm2wEzTfkjYLk23Vz9/N
	 GbfL5pyI92TaSfZ3tY+FD0GDofBtGbn657qPwOWJQdjfobHna/mqTbRFgABErZ+cGKAsa
	 QBxtsYRM4hJ0f+NZDZoamo2u9LT9IOr+8sqF/DvHxfsJAkcRXo3sXxMYgTW0ddoJvpe2v
	 mpYOhFFetFRNrKu4z/5G0kt1KhV68yx1K9VYQB49CxoCk4TPBiAFgn5H0FxH08lXkcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=29otjhiY1Zm84ynEaqnY0r3G10kGgykgRzwN1Ehvawk=;
	b=rxF4fFJjHYiVe/Ang/k1Ngqyn/3nQOyBqM1qfHkwcbkki+CWijVi92MA4K8kdgXZ6M4n
	 uKRj+eY8VwK2fM88B4W273eND1NDI1KqV+hFJcQP8oYVulk2uqy2vPkIYB3EEpVywWx7z
	 71hIDrDpFEmMg+/tkb82SqaUsh6qs9iBHS8rskdBH4N5r5BpmIFZqwITccwuAfhn+J82o
	 9LqQszdzySz5mQgXWplk+GHzdMa56AfujL9aOuXDsNqvjV6/LhAxNpKmEiKExJk+2L38m
	 UmePPhyj0w5oesHGnC8ZzDMe0ZL+Fl4tYVBoCqlP8lqBMS8b5MnL5hLXyk1PyqoKraA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zFc1pSy8;
	arc=none smtp.remote-ip=74.125.224.136
Received: from mail-yx2-f8.google.com (mail-yx2-f8.google.com [74.125.224.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFE6606A327
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 20:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EFE6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zFc1pSy8
Received: by mail-yx2-f8.google.com with SMTP id 00721157ae682-8b35e6f613dso3670517b3.1
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 12:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849435; x=1797454235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29otjhiY1Zm84ynEaqnY0r3G10kGgykgRzwN1Ehvawk=;
        b=zFc1pSy8Di7cLDO/6srJxeXhDBA+hoTjMlr82lioScPMoO9njHtMXf7iZpMcwafc7o
         ZDo2NHms1NqgKHHcX2pHMmc/IK597FuL/+mJiHZMsVjiczZeRX2jhuFzf/TyLy2cH/OO
         jAdiJJUAdwqNXtMYS14a3IZJ4ENEZxDhc6F78C3b9Vk41BFdel9f5GTbbl+6wJgZRvzO
         V1/HIS7w0eTjmT2n99/ML+pfXp/84knT17Jr2JzRpYnYBcOMk/6cA93SRjsn02/ljEH3
         IGq0uCzjQsxZGTl1HeXLZikKbbe3BzYX5elLh5gBLG5YQG7oOAZTVq8OoojCC6UyhTIl
         +GZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849435; x=1797454235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=29otjhiY1Zm84ynEaqnY0r3G10kGgykgRzwN1Ehvawk=;
        b=YbJJHaMMWiSVWD8/x1Ovg89BPvTNp8Eep+9os0bj+0o+YTJE9ZBccV7hfGsw5UZZJm
         ZwbMyiRexISj/hqoMR0Ul0JZ0duzV+6TtxU9ByLxFwnFouDuTE4MfyZJ9xiivIcLT4B7
         ATRXO68xsmbVS9FhdGAEDlarMAkzRGkASuA67wW0wQ1c9CMx8pvNKh2RT7/CTAVDag+6
         Ym27g8PcHQFXcUk4C1N2Y/BKeMmdfa30yLn4O5idgHcEFwJaJAWlUztkovoREyROCPLB
         jBWp7niCDb08RAkY//D1TvNgSRs6mOMnLEOvHqngoStP4yx0Nmpg5S0/NoKFUOTu7eLV
         BMBA==
X-Forwarded-Encrypted: i=1; AL+hErH78iESXyU2yNoZUKBwaQuNOqg0LSA9fpg/vzVWt9Nz9SQGrEpcZ5sWjl6EaRCFy6sVN41R5uBxfo/EamFWd28v@vger.kernel.org
X-Gm-Message-State: APuU4Z/l6wkgTjCQmI0rkjnHbOGxUbE0byF1QkC4uZmg9GQAjG65XLcm
	+JMuM29rrORfsaol84H0fGsHtRJUyV0O0km1n9/nv9/r8CnnHar+2sY=
X-Gm-Gg: AZFdTZett+MMbuJV5DGtZCK4+SQdRBROYJ3n15O1ZvS+OaZNgEDL6nT+gFB+kaiw69T
	SPm+KzloG2OnyedX34vW38gZJJ1896W1z4sdg8qmklBUgwLy3Vu+NHrjzqwNQ7e1PGosWmYP5Ho
	JB5+6XnSZx+tPcfeZMMxwfEYkJN35DhBvhKEmFbWWBWENtzD1GyJ8ggHbesYdeksuzSe1abheDY
	4QUeF0WuIAsAQU7ecwosnuY4AkpSBagLbHUtsuJneUOG24L2yIGPh9ng3nOEmr6gPBqQd85MpUz
	0Gb7CB96hc1Do+RkYHwIKn8OCCvhI5t8Q5UzFubZG3zxdOvK/bmSoBfopV35IlThxy48Ua+Xo54
	MDNJSOqFAEIYUEGT5ZT0+okxoxYZhWVNd250bHLVxfMNuadM2Weh2apTyzsfPR8IuA0ZaPkUNxB
	WuS/UHiN6Aq30g6luXGYJPLx/8Y2/2LaCrJ/f/H+Qucnd2+0iVII47qA02wSJPSY/drpO2+208r
	pRyvlWunwXHveyBZrMUuWv63JUcXxwIBTtsPtGaPy2SGWVKC+qzx7fp64dUrx3AjPUAvsVCXklp
	tdG3dT84ON9MN1FY6q2BkFJ4AFkqA6RMCXTAGi+n6INWB6d4BwfRicwoEmHWAN5mnm5xPw==
X-Received: by 2002:a05:690c:5716:b0:8b4:a76a:f628 with SMTP id 00721157ae682-8b735aa5fcbmr14556667b3.20.1796849435340;
        Wed, 09 Dec 2026 12:50:35 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:9881:7b8:66b4:e3c])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366dec83sm15029727b3.36.2026.12.09.12.50.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 12:50:34 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: Davidlohr Bueso <dave@stgolabs.net>
Cc: SJ Park <sj@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Lian Wang <lianux.mm@gmail.com>,
	David Rientjes <rientjes@google.com>,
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
Date: Wed,  9 Dec 2026 12:50:32 -0800
Message-ID: <20261209205032.95343-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209153911.ri6bt5hhdmnetwu3@offworld>
References: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com> <20261209054944.88433-1-ravis.opensrc@gmail.com> <20261209153911.ri6bt5hhdmnetwu3@offworld>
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

Hi Davidlohr,

On Wed, 9 Dec 2026 07:39:11 -0800, Davidlohr Bueso wrote:
> What changes in my approach is is underneath the hardware control
> (config, enable, hotlist read, interrupt) is split out of the PMU
> into a small per-instance core, and the PMU becomes one user of
> it. Then other kind of user is an in-kernel client, which gets
> the hot units as HPA ranges with the count the device reported
> for each.

Thank you for walking through the design in detail. Keeping perf
AUX available for userspace there keeps the perf record path open
for CHMU in the same way it is for SPE today.

> My series has a DPA range to HPA ranges helper in cxl/region that
> does this in process context; it would fit on the drain side of
> your path as well afaict.

That looks like what the cxl_hmu_dpa_window() path needs; I will
have a proper look at it once your RFC is up.

Looking forward to the series.

Thanks,
Ravi
