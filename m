Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296579;
	b=vnJDRR6y4y+4MqSAEu+XzbigHRyR1BMdm+HRoasBPKV0hgihySfmIQg8/VqAZlHsOKKT
	 HTdRXx1081GtnzTkBsWsWgfrNbsH+VJbjGkHh0swd1pjZfd+Y4l2+moxcecy6Hf0REmhw
	 r1WcacgyxfyKXZs+6hszrNm8YRb5H36cXTazujAG/MQX1LF6KDzMCZ1sFXjzFyaFGSq+B
	 7Ql82xleofsbYQNPf3FHFY5D2nVbz9yN6QSFrFxyESycUGYDxoKDLOCh0myozZwou0va/
	 YVhx9435OdFHz0OM0e6jGXtaFt1adXjIuy8+PvhbfJwy1PvTELzcAbpmWF254VPKY1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296579;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i8E65NUSmoqxNj8DkNVy//JeZT74UDBPCfqtLPE7C9U=;
	b=4LoeXkDH+hYdLBpc4LG0m3dLRgR+2Pz87v+fIyblvaiaeYrghBa5opoKoEOSlC3cnOIc
	 gqQPXID9SBMr0LVHZ9DsKkueKUA6as9EaHfJ6ve1tkE4bwj44oBnh2yDWFbQKwD+gnNQG
	 a/oK+IDViXEHadkH1h/LQjDx3S/5FnjRqNGTH3guaHyxLn1yZWqT2yS3nPRNAKNGxb06h
	 eFFoazmwi4Skz1PQIMjVzLs9UKsZ987+7tEhCfTnCzYPbsGZrU4Fl8L5OuXfi38wOI43r
	 hXZReQhAhNrwqExG8KcwjIzumlIRbd3yL0+yhRpnKTmRByEYuhsHWwuOH9goltTSpCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERnLjyIM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE913606A33B
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 01:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERnLjyIM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AF0B1F00936;
	Tue, 15 Dec 2026 01:02:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797296579;
	bh=i8E65NUSmoqxNj8DkNVy//JeZT74UDBPCfqtLPE7C9U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ERnLjyIMW0seGwFXfoNrGCrxje9jxM+J4XcDXagkuZmFGQzYaOdTMRPhcrjdAqzHu
	 YI9P1MiuIZs57WWpNCmyAENmblHXfEvjKeJEd2OPq+NdboRMheJiv5lIKyYgrrNOh+
	 lHh87dFOB41Q0Rbn6f3VUR9qJTUiYNFVIy8L3oLaM/U/Uegh8gMhude/DWquivJfIa
	 zKSso8CURrl3AbQ/q9wVJvv38CamkOYgCSOhMLOczQikyxawriqyz60HSm2DNzX7oM
	 dxKC+s01f9KgvnMDLRy7lssvC+iHn4KCHIdN6AilCzYK2pWOJEezLIhIaRi0mRXO98
	 GJsnZtb3CTPQQ==
Message-ID: <sashiko-outbox-269737@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/10] hid: increase the init priority of the HID bus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Victor Chernyakin" <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528477FB56F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 01:02:58 +0000

Sashiko has reviewed this 10-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SN1PR12MB2528477FB5=
6F241E10893D71A55F2@SN1PR12MB2528.namprd12.prod.outlook.com
