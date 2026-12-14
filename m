Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290973;
	b=A1Ls15T/ql86kSwkhrUked0Aow1gCFVUeOlhIVkcCaBWz8jBle4QKbP1n5/49TsqUTSu
	 Mymw1YdeU0Tak5DFn0A7UhMZVAhAAEsareRMaGuDxOX0VK1W73nH1IkegByMV4DLXLSwG
	 RCIifk7+MJXb8+qQoUettI567oY8BpGSAA+iutozi4KMMdqAKnvQTYeDtjRE3XkB2399d
	 OCIhTtTGgCLvTT4Bp56H4ArSSUy8qQ5sNW3XFY3NQAzntHBkBaFiTrhOH6/E4Io4ytTKo
	 xCsCEG4nBppu0YihUTZmIVFhJwKDbJI0w0ycHt4eGbq7ozcHLfQKhB/7bb30OZaVwbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eGLiMhCxGKSOld8vtwmQ0lt3SxP/TuezwF3tTtz0JOo=;
	b=shy6VbmodHkrfVGjvDTJDAbhbqi6vZ1NP/ZYx5AMQDAS8XgiFYFwkGVw2Ek1rXce1o8p
	 9o9MI+pTupT7M785h1yPkvRfLFU5X0E67p1jMnSvkoD3pQT0ZYDnzFgJv98eURYDii21Y
	 66afOohxN14TQflGLH1/qHe1iLTZClmixHvMptceBUutDRsUJNzKt/CSfykhTlpMElIov
	 fjuWT5gA1rGfoVaB+/g1CyGURyg8d/83IYxL5gnpf+5Lx9BwNvP2HdDPHf+K1dJcW+eQy
	 jaZ3Af3Aa17kt+P52/N4YUjYl9IpZOP6ky/zZJtOvEyHLDvc9nqz6Qn4RozKceRe+5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yK9mcpsJ;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CF5606A321
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 23:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79CF5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yK9mcpsJ
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso231725eec.0
        for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 15:29:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797290973; x=1797895773; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eGLiMhCxGKSOld8vtwmQ0lt3SxP/TuezwF3tTtz0JOo=;
        b=yK9mcpsJmslY0QD299tgUMzeQSKSP1PqNbxmIX/bx6jq1GgtI4qdiu95qx96O9xH8z
         WPsYe+rfZYcny2MM5lSQb9CfLQM8PJWC7Gvoudl/jCcocXYs5uXjTnzxs7Z210iGmfcG
         r9ONhWP5OYkWs2otVhqmxppJlEdrtYlKPpcHaY34zH5b2PZSDK8rGWtiNKAaZOflaRq9
         M3PkL5+HlXy2t8AZmrk9lu9UHyWFveu6QeDdrh4WzfGEwjD8XAu+gYLOoaPFgM//Vwlg
         G7gMBEhrCStHqh7co4kDsqv/KSdOSgdQJTADRa3/ci25te57p8qf8U9bYgmIALXYsovV
         aRvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290973; x=1797895773;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eGLiMhCxGKSOld8vtwmQ0lt3SxP/TuezwF3tTtz0JOo=;
        b=GWKaXQ0uEZDqLOId+RKvaIx/tYE3ljrotzIIJ0Faj2VXGn/6rzcecR3BEpl7Dr5spv
         9kPZzJuxbCZ364LuNvCud6VzPxBaQVSarHpPie1ctHfs3WMi0BiwPhh+BLmcIxk0qCRY
         9r4/bQq33rICoSHdOgReeP9dqnlUrkNdVITU4CfCYw0UqXSXVxL+iEhVw883uul0CWJV
         rxfN8/51bXiemnZ+C9W7jsT1ZQgQ0fLcksr926gFiF3UyMxVNf0j0M8qaHzgr/kQAIwq
         AWE/m3Ya9YxxEF95j6f7Eq1DOETMSQmk3SwaGIrqqZwGKmSznMB1o48FErfZQJEHsg4h
         4Phw==
X-Forwarded-Encrypted: i=1; AL+hErGBEoNgv5EmX7l1jbs1sAc4Jx/yEDqhjpZTuXgBsRLHKW3QyCqVwhvNIiL1xqRgynIsk6NxE0FDlBSfbg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF/bKyrDWRqRQ+xm4uNOMqu2YSzZO7lhexr+GPDckw0GDA2AeuG
	zOaDO5FbWdqhieq2qD1mlmuqTPptF75MYzSJfD3svNZkABMnfZ/6Oijp
X-Gm-Gg: AZFdTZcLQrk2/DdT1YoPLEj0ReqUXUm0kQq6b2sMe8mZs/zun6eyDSOSM/lvZS2HniO
	kYFKqo07L6Fj71k5yJ8aTHBNNpYrhVuTTlVDPbVHAV9olpt1yCE4aOsBADGi0mgF9cUJYmntbed
	cGxNWGA7HdvtBFEXt2ncnxWehR4V64wI0cO396k6DaI25UhM+90ssgpBs5Kqt4wWkMYQssVZtJ7
	1qfiRdrN870h7qGYfLBLzo/ZpGl2JiiokeLfvkvj88VSuuxBdvROnN+iaWFU4bdfwFaefDYyE9+
	dibjSYNzzfH6EK2CTHy21wOAKp6UguRAUyknprZcnQyMMOOIhOuZhtlj4s8lefJ5C9weQJZnllo
	46ESerb81oaStCOgj4OjXo9K3qw0aN034pvSYXQmzZ4U7/7146lhd+vfJb19bcTys8ISb4SYNSQ
	O76CvT1BYI8n9x5kwmSVBEwd36iMiKigDBUIdOHR+KhsjReKPFlwHSLG6lk0CSuU6Cdmr+N74av
	cNNZ2suyzGQaYxTcCG9FneNXewEruBjzHgxGyhghLXHDeNaCdxkomOaEJn1wRO7cFW6IFLVsBgH
	6l19TCpPe5eZf2qgiWnHB4wfStZdzwV6fyCoLOmxS69vFkUH8Odqi8dQSq8hijHOuIAZyCQZ9j2
	qi/+IDjgBWT3zODGL28o6rEpX2jY+ilH+6tpNSdQ0ZuPA26hrbLfOU2GXL8m9
X-Received: by 2002:a05:7300:72cf:b0:387:533f:71d7 with SMTP id 5a478bee46e88-389fc953580mr9768960eec.29.1797290972256;
        Mon, 14 Dec 2026 15:29:32 -0800 (PST)
Received: from lenovo (r186-52-237-228.dialup.adsl.anteldata.net.uy. [186.52.237.228])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm119626c88.12.2026.12.14.15.29.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:29:31 -0800 (PST)
From: =?UTF-8?q?Luis=20Felipe=20Dom=C3=ADnguez=20Vega?= <ldominguezvega@gmail.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/2] hwmon: Add Bitland EC fan driver for Lenovo ThinkBook 16p Gen 2
Date: Mon, 14 Dec 2026 20:29:12 -0300
Message-ID: <20261214232912.1689603-1-ldominguezvega@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayBTBmvj9kaD476z@monoceros>
References: <cover.1797215076.git.ldominguezvega@gmail.com> <148ea82940cfbdbedb064eb32b60956c75c26bcb.1797215076.git.ldominguezvega@gmail.com> <ayBTBmvj9kaD476z@monoceros>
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

Hello Uwe,

On Mon, Dec 14, 2026 at 09:38:32PM +0100, Uwe Kleine-König wrote:
> auxiliary_device_id is already provided by <linux/auxiliary_bus.h> and
> <linux/mod_devicetable.h> adds several *_device_id more that result in
> unneeded build dependencies. So please drop <linux/mod_devicetable.h>.

Right, <linux/auxiliary_bus.h> pulls in <linux/device-id/auxiliary.h>.
Dropped for the next version.

Thanks,
Luis
