Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917138;
	b=3Cei2cjbsROX02E4mWOluKQSDYYWCRPx2O8JxlItg+Xf4GYvUzMhPO21jbujPnEsCp0+
	 QJCOsonONK28cUaMptu3+d/TGPdHNzFASUDRt6ltatpHJPKBNIPslNNS6W/hW7hZud7NG
	 GnKFy0AyOGW5exPSjA4R9AzdVsjuuCIetLOtiZbc++kscNQaO9LCMNF+PentsqpwPkREe
	 JsYhyl6K93k0MvMp77GvBbd6REWRmFhXEjxYeCIGYcM53vT1g4jBD4xOIzPOLqqabigG/
	 qbZ+Mf9xqaKx8Mpg7AYFuNJ4o7Qc+af9xEbr6TUSJLy9x4OREUuC5zPKyAEJu0Q01Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917138;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZpCK+KNK2jTuVEofLifI8aXlRjfYO7GhCpzDmn/IApo=;
	b=KgbBqIpAG2YhdOi25lerC6eTbS1ZnAbfvwqR+VykZvvursbimNgO1EM+3WBp64R0IHTy
	 dmnWvHAv/iYuwXgruoBmOuRs5g0II1fw+U3hAEXFteCypwYGbdYTvirNgX635ATnT0Cyr
	 aKYBWXN3D2j64XlpOIAwUjRVOrw87iTj4D5Fd3d8W7Ztr4wRObMzzdfNrRtzZjXe6Oc/F
	 8/t7eGYwKafVuyzJCsIda3VyLbyhJfGxiGZSmqkBFhepeVfpWs3Smh2M1Soeg5IAXSpbJ
	 6t7euGoPXt1SdaP/9UUUT2PlbTybNvc1G9MIVBA5/fTHy3fwut8g0Nbu1WdIa6siK1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=EUS5u31c;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4BA606A31C;
	Sun, 29 Nov 2026 01:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE4BA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=EUS5u31c
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1795917129; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=ZpCK+KNK2jTuVEofLifI8aXlRjfYO7GhCpzDmn/IApo=;
	b=EUS5u31cFJxUu2isEj97P0dLWVGtXAY10DyOWM75jglvGYlOGNzQk6U9H9qC6ZL5cPdLy4boBgEb0dwh7glJamEl2qb/nkMxzosssJO6vOs7XnAKJvsft3YG4FwA6snCvYah1wN+T/FMA66PJa84aRszwkpkqaTDCyYhPgNoeB0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XFbZH6u_1795917120;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XFbZH6u_1795917120 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 29 Nov 2026 09:52:08 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Besar Wicaksono <bwicaksono@nvidia.com>
Cc: Saurav Sachidanand <sauravsc@amazon.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH] perf: tegra410: Fix C2C PMU init error cleanup
Date: Sun, 29 Nov 2026 09:51:58 +0800
Message-ID: <20261129015159.2780411-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128132359.2246185-1-jiangtianfeng@linux.alibaba.com>
References: <20261128132359.2246185-1-jiangtianfeng@linux.alibaba.com>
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

Hi,

After posting, I found Saurav's earlier series:
https://lore.kernel.org/all/20260514010629.76558-1-sauravsc@amazon.com/T/

Patch 3/4 has the same C2C init cleanup and already has Besar's
Reviewed-by. Will requested a respin with a cover letter on 2026-06-01:
https://lore.kernel.org/all/ah2gKxlr8mBSSg9f@willie-the-truck/

I missed that discussion before posting. This patch duplicates the
earlier work. Please use the original thread for further review; I will
coordinate any follow-up there rather than send a competing revision.

Best regards,
Jiangtian
