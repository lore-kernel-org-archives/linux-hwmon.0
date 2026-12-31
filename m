Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687879;
	b=D5HrALSfE3kJQv6rkdITS0h2GFbinQ1CRtOIuxuCv31z3YA4NaGtpwquWN8GgrLvFuhN
	 +gOH+zU7bX/QbflIKw5Ft9J7TTqtUYOxrH5MQkd6rJFbDrNnPVUkjkw+AxNpAEMht7Ir7
	 wc1859Y7UpXDNwLJCPrqtaOEM84c4UtshzyzaWG4BzpI8FfhernupBjX0fYlKzzWMXbK2
	 0smmDNj1U30NnrUrMqkfcPgVbbeEG6jpRbQmtP01J33BFcLRbS9kmyNWLhXccWEUbwmW+
	 ug1bXoU4eUqMTM97k1PZkvByO3N/BxbZhCF9dmdRIp+fYWME4yKA/HANMQMTjT+dfug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687879;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rkiQc/z9MYllmmG7LkSfSGvzH3h/nk6xiP/ZZH0DsaI=;
	b=Lk5dxZScWlWS+cxhxDtWwwxL/NZ7b10EXfTLvIBOVch/Z9CxdX7dwN2xEo23osIB7kVH
	 BhZFoSgjIZ99GYGoPVyLUKpb2YqpANK0rmvzyWCXdFkL08BOM5FgFF++zNXSTEvYYNIJt
	 LoRwCj43pTpanRJsBkDzSg0gv/mDCaeXgZJW6S2ZWrkmqA9T2NPVw43B+JFYviPqA+j6a
	 2DahTQyWGgohs69njhVZ4oi8RlcVHx5xDZlSIaskZpx5FkumgcSIFgB7+SWRHWdYQAtQ2
	 kfySG37LGv3/oAYlsf50Y6Ejwj52bacitQcddXXLUEb1/Y82oT3YG1i5p/L4T/FcCkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3449606A31F;
	Thu, 31 Dec 2026 03:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3449606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: a0b77a9204ca11f29a56ed5b684f684d-20261231
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:f056e0a0-8387-4ce4-bfc7-dee9889d7d0d,IP:0,U
	RL:0,TC:0,Content:-5,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:2c61657e752bc29aa88dec9faa9809ff,BulkI
	D:nil,BulkQuantity:0,SF:81|82|83|102|136|865|898,TC:nil,Content:0|15|50|99
	,EDM:5|-100,IP:nil,URL:99|1,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,
	OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a0b77a9204ca11f29a56ed5b684f684d-20261231
X-User: liupeng01@kylinos.cn
Received: from t14 [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <liupeng01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 222198913; Thu, 31 Dec 2026 11:31:12 +0800
From: liupeng <liupeng01@kylinos.cn>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Guenter Roeck <linux@roeck-us.net>,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	liupeng <liupeng01@kylinos.cn>
Subject: Re: [PATCH v4 0/2] drm/nouveau: Fix memory leaks in debugfs and hwmon init error paths
Date: Thu, 31 Dec 2026 11:30:52 +0800
Message-ID: <20261231033052.20929-1-liupeng01@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261009115151.13877-1-liupeng01@kylinos.cn>
References: <20261009115151.13877-1-liupeng01@kylinos.cn>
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

Hi Lyude, Danilo,

Gentle ping on this series. Both patches carry Lyude's Reviewed-by from
October, but they don't seem to have made it into drm-misc yet. Is there
anything else you need from me to get them queued, or did this fall
through the cracks?

No changes since v4; the patches are unchanged.

Link: https://lore.kernel.org/all/20261009115151.13877-1-liupeng01@kylinos.cn/

Thanks,
liupeng
