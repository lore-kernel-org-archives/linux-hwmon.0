Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795901090;
	b=r38dDDTd5/MhIrytDB4uOL14CT+73/V7s8FCVUinpgCx2tHyQJ6npiPUNBQTnc+yVau3
	 /EXPbhn9rCoL4Rt6jHfBGflIL7AdMA9NRiRJC4ec9lK1PwVI+WhJVoj5a6I1MBVq6E8nh
	 7OLjbv33yTnZ8y9jMdwneern5GoF4dluuJRIDVgWo7Xf3gOcsxvcJewySYExdgLoopdyR
	 WJeB74Ub0H8jE6GsJFzh985LhD1AAbYOJR0a+qkVektafoKfFEzXle8iGelBh405PkIHv
	 0VRyNXjI4DRO51O7lEax5Goxo1J/QHU0pBK0IaSlEoXVB8ehIsIzSpR83q+zEVpEmwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795901090;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=qBfaXWn6n3Aa8eX58rxZyE5TXLpwtn8Ek2xYNUBKcps=;
	b=10sYKcUEwGKHB37wjIeI97WSW4BHBYinfaNB3IJmXKoz7AycO1sxjfcRf1wc/af45jBY
	 z9CMSF4INSYm1vueXsnAOa2GAgN5kCaDCebwVM4WJgPTrGLKPIPJ4FUDIsfD5VXjL3vbH
	 ZEs/ui/VLJ3AruPREc6qvyeyB81oFjp3fGxzjQhwtAxobdybDYHRNskOtusLabYIz5Xx2
	 pMQgH63a1ib8zhrQ02zOShWga0dtfxsOLqCA4ITK/uGwIHXv7kiZo1j7thQnG/g5ZvRXg
	 1j2yt1DWa+w87M6eYw+3UJ/3oR6LryG5cfKvGCFRQ0w3QtAE20VDyEMvpaV5uly0eWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bojanowski.me;
	spf=pass smtp.mailfrom=bojanowski.me;
	dkim=pass header.d=bojanowski.me header.i=@bojanowski.me header.a=rsa-sha256 header.s=MBO0001 header.b=ExC03mAk;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A357606A321;
	Sat, 28 Nov 2026 21:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A357606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bojanowski.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bojanowski.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bojanowski.me header.i=@bojanowski.me header.a=rsa-sha256 header.s=MBO0001 header.b=ExC03mAk
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jcNbK61Vhz8vHS;
	Sat, 28 Nov 2026 22:24:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bojanowski.me;
	s=MBO0001; t=1795901085;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qBfaXWn6n3Aa8eX58rxZyE5TXLpwtn8Ek2xYNUBKcps=;
	b=ExC03mAkRbKCHwE4LNdQYlvKm4jtihyHhQ5bEhnR3SsgenFQLlXRICDT/RSn1wzD80MLRL
	62MSHBaVv5YBOh9262b5nq9iRAGodaoqeRlAFVYhEIp2UanV3Yx5co0jYH0HuSHzNlrckm
	xqRYxrl2zjwUYvuuzj96ZXJzQ3kzmzELl94NrlhiYtTNs1LTVjxRefyb7sKe2S6J+9yGC7
	vbho+0BVvvSZ3eZbQKT7qJ4Nn9cJ9CQCOJFvTiqdAanErhGn++8NnZCA2SHtWs9w3QN7xa
	NIl2RweVJIpn5ioSlfa6IeCMPW/S3bgx8RLFhDiFaAJFUU+TNwgi+qfwDiZPZA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of tomasz@bojanowski.me designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=tomasz@bojanowski.me
From: Tomasz Bojanowski <tomasz@bojanowski.me>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Hamza Mahfooz <someguy@effective-light.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] hwmon: (nct6683) document unload behaviour, report fan step times
Date: Sat, 28 Nov 2026 22:24:42 +0100
Message-ID: <20261128212442.197517-1-tomasz@bojanowski.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128205511.177514-1-tomasz@bojanowski.me>
References: <20261128205511.177514-1-tomasz@bojanowski.me>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jcNbK61Vhz8vHS

A clarification to the cover letter: the reported times are the ones the EC
is configured with, not always the ones it applies. On pwm16 the duty cycle
changed by one per configured time at 300, 700 and 1000 ms, but by one per
200 ms when the time was set to 100 ms. The description of patch 2/2 gives
these measurements.
