Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850286;
	b=UEkzP/lDCW8yzQRkkctXSPlNjVEe5AtMVd2oBV9rHyin+GLkFjABlIPsuOU3TmmlxjCP
	 kN2j8XSpxCQng5SsPCVM8Sc9x3mHBjaF+pzo6+MlzeW/DiMOudZrCE3CdGZMhmoAIBmAX
	 ua3aIoDa9td9LSitlJe08It8ewShgZo4lgnVsamkC+gq87e+mChngPyc/zvdPU1pEjyTe
	 CwH3TXTgG9zWaH/843joi9O2jJ6+M8lywQVt4FvppYQlkbARhzsz7dpTcR831tRVUOUw/
	 u95L1H38QhC4BoprCwyYyqKUgbNWRPIsAwxIjGyeb+5i5riVPUCY1F62RE9nGWhg9FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850286;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=XGzP+cDjkqO9wcj6mdV8oxjZ4bngTHwsPu6Fg1IGtq0=;
	b=aVRkJCBroIK6dGU6R638S+7bA8dwEnuZ70N99JIA5uYj8pJAUQHwiAOUjh0YTfuL8OVh
	 30eW37XGgHBlwiaQ5Hh+/COBqsbzI/8XMXzOpijp2ebb2OFGP/5aGXGou375hnatYn6oD
	 PvJHrLMb6HGGW3mX7aHvu+u33g8vwsx1VNn3JFYDNS9JUncCcfBRcRegK/twivoAzlTVA
	 ddUyXVccJlW8meLyPyGBal/nKKoLRj6Qw6xC6qQAhAKbia33vLLHB305UaGr/vpY5p2Og
	 TEuYX17oyS6vCPbldg/uLSvFia+tvPmxWSAqkxg6ualHlh6rB49CrDvaZIHPYhufs5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A9eRELC2;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC6F606A31A;
	Mon, 21 Dec 2026 10:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A9eRELC2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797850286; x=1829386286;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=XGzP+cDjkqO9wcj6mdV8oxjZ4bngTHwsPu6Fg1IGtq0=;
  b=A9eRELC2RaBpab06gcytzhIcK/nMVMnGD5gAXWbKedtR6roEdh8/gKnM
   JthrauEIFCdG7cq3y9pCXukoaW82V/1O6VxvUolb4kMTjwWdIWIxUD+k5
   u4pl2y2o+iGkocjtL7T3vwqggOAkCHCmfi/ZsKC8qAnFvXqdBM4R8xgHm
   qZdaMZEVJy/kuXyXdrCIip22dlMDZH/DQXGFa55dlwsVHC3HDZWVNVAWW
   cLuPTiYaHwRP9iozcF9ygtfxoZP0lvQvMMAWuWa3aeM5smO0YQ5W8VDU7
   ZL1qb8/PylDIXzOEI4MvSFQ6f5B4090pxrb9Hbob78NwmUFge08MjniKg
   A==;
X-CSE-ConnectionGUID: bMBV8O4HSeu/PQpOnBOiIQ==
X-CSE-MsgGUID: a+ITDDrXS0OZjvyAlLkS3A==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6793941"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6793941"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:51:25 -0800
X-CSE-ConnectionGUID: 0pmSHrCORhiNvYZniCOkkA==
X-CSE-MsgGUID: aNZTsa9fTFKJgQNPBKOR4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20408476"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 21 Dec 2026 02:51:22 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfazA-000000000Nn-1kHq;
	Mon, 21 Dec 2026 10:51:20 +0000
Date: Mon, 21 Dec 2026 11:51:10 +0100
From: kernel test robot <lkp@intel.com>
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: oe-kbuild-all@lists.linux.dev,
	David Collins <david.collins@oss.qualcomm.com>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
Subject: Re: [PATCH v6 2/4] soc: qcom: pmic_glink: Add GIO pmic_glink instance
Message-ID: <20261221114153.HL7h4vSP-lkp@intel.com>
References: <20261218-gio-framework-rtc-driver-2026-10-12-v6-2-b1cb790c2d66@oss.qualcomm.com>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-gio-framework-rtc-driver-2026-10-12-v6-2-b1cb790c2d66@oss.qualcomm.com>

Hi Fenglin,

kernel test robot noticed the following build warnings:

[auto build test WARNING on fe13a9e3e62e03e2d6daa2754c77a6377b1b12da]

url:    https://github.com/intel-lab-lkp/linux/commits/Fenglin-Wu/soc-qcom-Add-pmic-gio-GIO-framework-driver/20261218-033528
base:   fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
patch link:    https://lore.kernel.org/r/20261218-gio-framework-rtc-driver-2026-10-12-v6-2-b1cb790c2d66%40oss.qualcomm.com
patch subject: [PATCH v6 2/4] soc: qcom: pmic_glink: Add GIO pmic_glink instance
config: loongarch-allyesconfig (https://download.01.org/0day-ci/archive/20261221/20261221114153.HL7h4vSP-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221114153.HL7h4vSP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221114153.HL7h4vSP-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/soc/qcom/pmic_glink_gio.c:466:6: warning: unused variable 'ret' [-Wunused-variable]
     466 |         int ret;
         |             ^~~
   1 warning generated.


vim +/ret +466 drivers/soc/qcom/pmic_glink_gio.c

   460	
   461	static int pmic_glink_gio_probe(struct auxiliary_device *adev,
   462					const struct auxiliary_device_id *id)
   463	{
   464		struct pmic_glink_gio *pgio;
   465		struct device *dev = &adev->dev;
 > 466		int ret;
   467	
   468		pgio = devm_kzalloc(dev, sizeof(*pgio), GFP_KERNEL);
   469		if (!pgio)
   470			return -ENOMEM;
   471	
   472		pgio->dev = dev;
   473		spin_lock_init(&pgio->lock);
   474		init_completion(&pgio->ack);
   475		INIT_WORK(&pgio->init_work, pmic_glink_gio_init_work);
   476		dev_set_drvdata(dev, pgio);
   477	
   478		pgio->client = devm_pmic_glink_client_alloc(dev, PMIC_GLINK_OWNER_GIO,
   479							    pmic_glink_gio_callback,
   480							    pmic_glink_gio_pdr_notify,
   481							    pgio);
   482		if (IS_ERR(pgio->client))
   483			return PTR_ERR(pgio->client);
   484	
   485		pgio->gio = devm_pmic_gio_register(dev, &pmic_glink_gio_ops, pgio);
   486		if (IS_ERR(pgio->gio))
   487			return dev_err_probe(dev, PTR_ERR(pgio->gio), "failed to register GIO device\n");
   488	
   489		pgio->wq = devm_alloc_ordered_workqueue(dev, "pmic_glink_gio", 0);
   490		if (!pgio->wq)
   491			return -ENOMEM;
   492	
   493		pmic_glink_client_register(pgio->client);
   494	
   495		return 0;
   496	}
   497	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
