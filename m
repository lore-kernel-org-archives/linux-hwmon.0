Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521725;
	b=oNd2arHtOo50AExKwh4F2YwDfFNEqg7xGtc6/bnwZ+UDIVDXSp6yTpgc9OiZ4SPuTjbi
	 racfXkScUi6FPF+YKxc2NZCdQggHjcG+xEvmO722jObRb84ylZIoWyaQjgJ4G2VF9Qm4E
	 w6y3lA+bU2JJKt+u1Pr94wOMMo7Qb37Dds7s8xEi002NpJnowtbbrjBoP0lE666A4iDxv
	 klza4aOnEG+vZwsl+PVtWazqTA70vDjB43cO8yeIozZHijUbtcFlYiSOnpaUqcHjW835T
	 CL/qOJo8tOG0rZ5e0o8A6GW1lIHvXn9FH+EuxtgQrqvPwn3bUdhMuBqrFFgwg8v6XfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521725;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=LIRAVwcvCi/W7Z9Y5RSaP0t2Ifok42Wwfaur1etFhm0=;
	b=SzUlXV7CeF0aQbb0HTb1V/+vUgtQ/2HU3WSBNjgaj2b6twnenNhz9eK1AkM7hZzKts3s
	 9wXN9i2VoeW/uh08o/VoXqS130LyxCqueb5ygraLdmdVeXF+vkq4PJiEBzvxW7Ot+MsFU
	 CPFss7aOx0NQKAJFdTSOPC0RiA29DW+DrrXXEOdPGelpjFkyTSvF1krAVmJ2ts+fXV1cO
	 1/fg5794NNzgFDyBi8k/yUL8byZd+AjVTISrTqRaqxbzkF7kkGtj6194WgQUN2nwWJi6X
	 QTkDeJ24BaOBD0sLsAwzowOahnbKMCAzbj3G8hl+9UkP6tnzTtdOq1nKCauhKwy5QxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=VTVge5Qw;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A26D6606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 15:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A26D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=VTVge5Qw
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id eD3BxbsBuOOJneDVrxNfTR; Thu, 17 Dec 2026 15:35:23 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eDVqxsyCrdTimeDVrxKtTH; Thu, 17 Dec 2026 15:35:23 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b24013b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=e3ZOyXrU5lCs-SRDBOsA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=LIRAVwcvCi/W7Z9Y5RSaP0t2Ifok42Wwfaur1etFhm0=; b=VTVge5Qwaaew
	zJzwgKjLWjYlBPCzcHkc4pe8X4LjRMcBBdafL0Gsg+IU2ghon4xEE+zWeBTQykMPXbllT7zFqHBHW
	v+ss00mMtJqFbhUD6PKpNuj8JdudJg0ELKAucZ8lvL6gk7zmlqeWbY7PEdLLfZmbWdAEdhpcWkbS7
	8HpAvEsHRLHDkEFqt/FR9W3/58phXTcY+ettfF6sYuilMbDCL4RJxbmzItIdPp7hgaLtjed+M3QEI
	qFlKdtV34UFKuccaSRvEty7JtoPavcw2mDv0yFGBG2uAn5BIDj2FiSdFraE7YegtUz8DWNu9iXbcc
	jQVuomWLLfyF4QvJkDMjOw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:38820)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeDVq-000000026ue-2gyu;
	Thu, 17 Dec 2026 21:05:22 +0530
Message-ID: <3535d392-0cfd-4149-949e-4f7730798a9d@roeck-us.net>
Date: Thu, 17 Dec 2026 07:35:21 -0800
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hwmon: (xgene) fix teardown race in xgene_hwmon_remove()
To: sashiko-reviews@lists.linux.dev, Yaohan Li <shunsheng1218@gmail.com>
Cc: linux-hwmon@vger.kernel.org
References: <20261217142621.2183503-1-shunsheng1218@gmail.com>
 <sashiko-outbox-275495@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-275495@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xeDVq-000000026ue-2gyu
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:38820
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 12
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfAhaEekYVjPd+BrtoyaE71hqpYbaAfX3pn+43vWamTOkC1FHap5Jg6qRZKNCXEn1g1GbylKPyVahqZgYuonArNnnC7vT5GKRM1FBx0h6L5IyqPAQUP8q
 212MiaXqSda+gk8wCme0Sz1GP2Gzk5mTZzMKAO4Q85tDiH32xCXU/Z+hm0140M7x3q/B4xlxHa12KY2VMggOvRpHETQHUzMFd4Vq0dOdFsElVTuyejzKtjm1

On 12/17/26 06:36, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] hwmon: xgene: Fixes tag cites wrong commit 2ca492e22cb7
> --
> 
> commit d96da24b85debb9c074d947e3a4778f278df6dbd
> Author: Yaohan Li <shunsheng1218@gmail.com>
> 
>> hwmon: (xgene) fix teardown race in xgene_hwmon_remove()
>>
>> Commit cb090e64cf25 ("hwmon: (xgene) Fix use after free bug in
>> xgene_hwmon_remove due to race condition") added cancel_work_sync() to
>> xgene_hwmon_remove(), but async_msg_fifo is still freed before the
>> mailbox channel. An RX callback (xgene_hwmon_rx_cb() or
>> xgene_hwmon_pcc_rx_cb()) firing before mbox_free_channel() or
>> pcc_mbox_free_channel() can push into the freed FIFO and queue
>> ctx->workq again right before devres frees ctx.
>>
>> Moving cancel_work_sync() after freeing the channel is not enough on its
>> own, since in ACPI PCC mode xgene_hwmon_evt_work() reads
>> ctx->pcc_chan->shmem, which pcc_mbox_free_channel() unmaps.
>>
>> Unregister the hwmon device first, use disable_work_sync() to drain
>> ctx->workq and block further queueing while the channel and PCC shared
>> memory are still valid, then free the mailbox channel, and free
>> async_msg_fifo last.
>>
>> Fixes: 2ca492e22cb7 ("hwmon: (xgene) Fix crash when alarm occurs before driver probe")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
> 
> [Severity: Low]
> Does the Fixes tag point to the right commit?  Commit 2ca492e22cb7
> ("hwmon: (xgene) Fix crash when alarm occurs before driver probe") did not
> touch xgene_hwmon_remove() or introduce the async_msg_fifo and ctx->workq
> use in xgene_hwmon_rx_cb() and xgene_hwmon_pcc_rx_cb().
> 
> The teardown ordering bug has been present since the driver was added, and
> commit cb090e64cf25 ("hwmon: (xgene) Fix use after free bug in
> xgene_hwmon_remove due to race condition") left it incomplete.  Should this
> tag be:
> 
>    Fixes: ed42cfa881e1 ("hwmon: Add xgene hwmon driver")
> 
I agree.

Guenter

