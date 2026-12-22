Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950166;
	b=hyVrEae/PTrKdjWc3gvsDKc32vCfnCtPKw9hC1Pr1gQLiEWa1M7YosF/v91HJ6bVDEaW
	 Na1WA/GOWpNS+ToAKRUyKVuqiAuhA1YXFXzDVKy2+m6pUruAmP4QoKXxE+tct9jalWfiB
	 Pq6rqw1P/97SPAfPVqi5ByHuN7mRrKrCoqWrFespZrEVRyYpv+so+sex8BoKPq2GC7tez
	 ptYrOiOw8ksSqNugyNQpLAIqYUngfg4mpLMvFD9m2Iconav0b+UXByAVYgRzlFIxxMLTL
	 8D8/glDe0XSC43U76cz2fUufNIS0ZEb3Sn2l33vbFpQOCNTSJ3eTWl/3+EyZSujDKNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HNRydZWsOJtwMCji7fsViqJjjpUlS+v/6OLYDpqLgIU=;
	b=Z7ytcQP5mO6Jk00U8q0x0DQZ9GzdfPvS3WpZHNFhzQgR//VOxshfVO7p1HzobtbZ3vVY
	 REYteUd2eOWHRcP8vIdOJEkPhGzHeQG7FigLsTstDVTmeJBum1JgA2eOVGkta8xx8My2z
	 NqNvDFd5NMoejPWaWpvQKEPV33kxI/TzKqXiBLq4VQsENPZQDmCQMMA/VWuzJT9fOSd83
	 xiVzetQiRfm0TW5c+VsdImE8UbtXtqHfWnwH/gfi95tStYyJ6J50zs4FqnRGnhMDTz6Sd
	 JRhkknX0FigqZf6BjSPZHrPI271n/N0xYNmwgMBYqC6kEygKl2r1fVwuPZ40McccuAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enkQtEhO;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75151606A333
	for <linux-hwmon@vger.kernel.org>; Tue, 22 Dec 2026 14:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75151606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enkQtEhO
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so8084175e9.2
        for <linux-hwmon@vger.kernel.org>; Tue, 22 Dec 2026 06:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950165; x=1798554965; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HNRydZWsOJtwMCji7fsViqJjjpUlS+v/6OLYDpqLgIU=;
        b=enkQtEhOLs0RnJaxqmv0cMwsSVfogMyUKtVeAFel1g5kosoNzWAoEv+HZKz9EIxv07
         efVSYYs1hYYeyq9iHn1RBGwZ4bMyu9IODTt/WJSDrQtLztPLHHURtu3rJNkwTwFB/xeP
         +iAjDaygLx/L4+aR2pupRVUqOzK0PuKzmn+sljZR9Tu8fBiF2Fyus2wjSj1uNQ/hN9VA
         fQTOYy1B2eH5jO+RbOmRk7ABWcoLf6PLsDwvtL8+t88xJN/EZ3i82QPijuAWgv7Kn5dK
         2XybOWopWixgX+PkF0mJFQiJJuRdoM7EQxa3q23GPIYskqUYdJ0ofZhQMpKqQNPf0+hr
         4h2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950165; x=1798554965;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNRydZWsOJtwMCji7fsViqJjjpUlS+v/6OLYDpqLgIU=;
        b=ubCiMXj3DtH6NB4+e1Su1Qu7VRdq2YVPKvY6Eo6LQhyiRrLz5Jc5p4zFsEh71CSiKL
         qwM336aHhZwkZr5f/0IxVtp8rdRq5naT/XM+FDX4EZqU9efQmRTCMpzPgff4nmlKS3If
         L4bZKQDFeo3Oknid40v/skBaK7zsjZ4z45+SgeDWWA1g7cFiViRoz5ZZC0/7FIaFpt8C
         PE8eEtjjgME2kxM+oQlPT2AnN9NxsXA5y9DJBEwV0r0Oi/xY/cwHBVAbp4Zw21LCLRCr
         BksFxMuLGbDSFkF3jsqMieRDqDoFycdKbrSjrQNuEJ6/z/knUSujGLMaEKJ3LJQV7cP0
         FCVg==
X-Forwarded-Encrypted: i=1; AL+hErGrsmVDG6uMR2RKt7pubJ/O2b+ypc1iMk476fUxP3lzgYTw+gfCs0ayj6l30E59Ws14yP83++7F19Lntg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHk+zQ+ti5lrK3pvbI+XPcWyHFgKgBz9LKBgXlb6ezzbwvovJH6
	+l0BR4NUpHwnjkwPuv+cl8Rpl63ptvT06le65EQBTT2u9zS6TTe0Fjq1
X-Gm-Gg: AZFdTZfAsu1hRd/Z7lfz5a2b/jc4qv8U9YtDujGb4WZFUnXTG+L1ySlB/3ZO/lOPMI1
	+CDTCWzcY7zZ3havSChWJYaJyBq3+h6sAAQKCrQnoOLNN37OF+R5MPDGffFS6L/GPC/jEJUcMTW
	y2lqebfNsCryREhRf/5we3oS6dq51WOQKtcW/615nXT7ZlHnbs3SDdfuV+F0iEg53cfnswboBIC
	rrRRi2clyYgqqR4RPITwwrX5uj3a0mIhFkgKDbfQ/PmbqEluWubSL3I5n09gxaI5uAW0LbbdDgp
	EexoDY7Odkqw1KrLkXDM0XKxTrkIpd5c8ZbpCWC0IAXMaLjup991H2WByfiodvPljo8qRoQUM+H
	S+dxPcLrv5Db2hGFPNZI/hiLN/QmmqwbbP6IiIBaBIFc9lxMl8jVotGhoOvbMcwrFv0UjY/zN21
	TwpHuLrcXyp2OLQh7wqbDi5VhPpD6Z0k67i7MraiRAcXCgWj/evkylsCKyP7PBckKUFEuoX4qLL
	LECtKxAaI1DrlajKcQ/3DiytfiThalb2JSTkr4tCyD/VJXCQJhYg8/6EJigxDXgZr6itRs97Xzp
	3aaENNth88MukVt2OYRpY2x37i8P9xE8JLBFTnX+q04lm/lVvwHNkn8=
X-Received: by 2002:a05:600c:3485:b0:4bd:b556:6a56 with SMTP id 5b1f17b1804b1-4bdcf8a327emr38561445e9.18.1797950164637;
        Tue, 22 Dec 2026 06:36:04 -0800 (PST)
Received: from CachyOS ([85.153.238.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm23754843f8f.50.2026.12.22.06.36.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:36:04 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: ricardo.neri-calderon@linux.intel.com
Cc: linux@roeck-us.net,
	jm5905938@gmail.com,
	dave.hansen@linux.intel.com,
	andriy.shevchenko@linux.intel.com,
	ricardo.neri@intel.com,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Add Ricardo Neri as coretemp maintainer
Date: Tue, 22 Dec 2026 17:35:09 +0300
Message-ID: <20261222143509.227054-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218-ricardo-maintainer-v1-1-686f2ccbca49@linux.intel.com>
References: <20261218-ricardo-maintainer-v1-1-686f2ccbca49@linux.intel.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Ricardo,

On Fri, 18 Dec 2026 17:29:44 -0800 Ricardo Neri wrote:
> Add me as a maintainer alongside Aveline Noir and Asaf Nuri
> Bertizlioğlu to share the review and testing of coretemp patches, in
> particular for new processors.

Welcome, and thanks for volunteering. Access to many Intel
processors and their documentation will help a lot.

Acked-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>

Thanks,
Asaf
